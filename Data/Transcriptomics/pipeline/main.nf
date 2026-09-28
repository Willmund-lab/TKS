#!/usr/bin/env nextflow
nextflow.enable.dsl=2

params.debug = true
params.sra_mode = false
params.sra_path = "./input/*.sra"
params.fastq_path = "./input/*.fastq.gz" 
params.salmonIndex = "./index/tks_index"
params.multiqc_config = "./multiqc_config.yaml"

/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    IMPORT MODULES
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/

include { SRATOOLS_VDBVALIDATE} from "./modules/vdbvalidate.nf"
include { SRATOOLS_FASTERQDUMP} from "./modules/fasterqdump.nf"
include { FASTP }               from "./modules/fastp.nf"
include { SALMON_QUANT }        from "./modules/salmon.nf"
include { MULTIQC }             from "./modules/multiqc.nf"
// Replace FASTQC with FALCO for performance increase
include { 
    FALCO as FASTQC_PRE;
    FALCO as FASTQC_POST}      from "./modules/falco.nf"

/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    WORKFLOW
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/

workflow {
    salmonindex = Channel.fromPath(params.salmonIndex).collect()
    multiqc_config = file( params.multiqc_config )

    // SRA mode
    if(params.sra_mode) {
        reads_ch = Channel.fromPath(params.sra_path)
            .map { f ->
                def name = f.name.split('\\_')[0]  // Split by "_", take the first element
                tuple(name, f)
            }
	SRATOOLS_VDBVALIDATE(reads_ch)
        SRATOOLS_FASTERQDUMP(SRATOOLS_VDBVALIDATE.out.reads)
        FASTQC_PRE(SRATOOLS_FASTERQDUMP.out.reads)
        FASTP(SRATOOLS_FASTERQDUMP.out.reads)
        FASTQC_POST(FASTP.out.reads)
        SALMON_QUANT(FASTP.out.reads, salmonindex)

        Channel.empty()
            .mix( FASTQC_PRE.out.fastqc_data )
            .mix( FASTP.out.json ) 
            .mix( FASTQC_POST.out.fastqc_data )
            .mix( SALMON_QUANT.out.results )
            .groupTuple()
            .map { id, lst -> tuple(id, lst.flatten()) } 
            .set { log_files }
        }
    else { // FASTQ mode
        reads_ch = Channel.fromPath(params.fastq_path)
            .map { f ->
                def name = f.name.split('\\_')[0]  
                tuple(name, f)
            }.groupTuple() // groupTuple added to combine reads
	//reads_ch.view()
	FASTQC_PRE(reads_ch)
        FASTP(reads_ch)
        FASTQC_POST(FASTP.out.reads)
        SALMON_QUANT(FASTP.out.reads, salmonindex)
        Channel.empty()
            .mix( FASTQC_PRE.out.fastqc_data )
            .mix( FASTP.out.json ) 
            .mix( FASTQC_POST.out.fastqc_data )
            .mix( SALMON_QUANT.out.results )
            .groupTuple()
            .map { id, lst -> tuple(id, lst.flatten()) } 
            .set { log_files }
	}

    // Collect log files and run MultiQC
    MULTIQC(log_files, multiqc_config)
}
