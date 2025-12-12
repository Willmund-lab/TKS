process SALMON_QUANT {
    tag "Salmon Quant: ${meta}"
    debug "${params.debug}"

    publishDir(
        path: "results/${meta}/Salmon_Transcript-quantification",
        mode: "copy",
        overwrite: true,
    )

    input:
        tuple val(meta), path(reads)
        path(index)

    output:
        tuple val(meta), path("${prefix}"),                 emit: results
        tuple val(meta), path("*lib_format_counts.json"),   emit: lib_format_counts
        tuple val(meta), path("*info.json"),                emit: metainfo_json
        tuple val(meta), path("*flenDist.txt"),             emit: flendist_txt

    script:
        prefix = task.ext.prefix ?: "${meta}"

        // Ensure we have a list to search
        def files = (reads instanceof Path) ? [reads] : reads

        // Match exactly *_1.fastq(.gz) and *_2.fastq(.gz)
        def r1 = files.find { it.name ==~ /.+_1\.fastq(?:\.gz)?$/ }
        def r2 = files.find { it.name ==~ /.+_2\.fastq(?:\.gz)?$/ }

        if (r2) {
            assert r1 : "Found R2 but no R1 for ${meta} in: ${files*.name}"
            """
            salmon quant \
                -i "${index}" \
                --libType A \
                -1 "${r1}" \
                -2 "${r2}" \
                -o "${prefix}" \
                --numGibbsSamples 30 \
                --useVBOpt \
                --seqBias \
                --gcBias \
                --validateMappings

            if [ -f ${prefix}/aux_info/meta_info.json ]; then
                cp ${prefix}/aux_info/meta_info.json "${prefix}_meta_info.json"
            fi
            if [ -f ${prefix}/lib_format_counts.json ]; then
                cp ${prefix}/lib_format_counts.json "${prefix}_lib_format_counts.json"
            fi
            if [ -f ${prefix}/libParams/flenDist.txt ]; then
                cp ${prefix}/libParams/flenDist.txt "${prefix}_flenDist.txt"
            fi
            """
        } else {
            // No R2: use single-end. Prefer *_1.fastq(.gz); otherwise fall back to any .fastq(.gz)
            def single = r1 ?: files.find { it.name ==~ /.+\.fastq(?:\.gz)?$/ }
            assert single : "No FASTQ files found for ${meta} in: ${files*.name}"
            """
            salmon quant \
                -i "${index}" \
                --libType A \
                -r "${single}" \
                -o "${prefix}" \
                --numGibbsSamples 30 \
                --useVBOpt \
                --seqBias \
                --gcBias \
                --validateMappings
            
            if [ -f ${prefix}/aux_info/meta_info.json ]; then
                cp ${prefix}/aux_info/meta_info.json "${prefix}_meta_info.json"
            fi
            if [ -f ${prefix}/lib_format_counts.json ]; then
                cp ${prefix}/lib_format_counts.json "${prefix}_lib_format_counts.json"
            fi
            if [ -f ${prefix}/libParams/flenDist.txt ]; then
                cp ${prefix}/libParams/flenDist.txt "${prefix}_flenDist.txt"
            fi
            """
        }
}


process SALMON_INDEX {
    tag "Salmon Index"
    debug "${params.debug}"

    input:
        path(transcriptome)

    output:
        path("salmon"), emit: index

    script:
        def args = task.ext.args ?: ''
        """ 
        salmon index -t ${transcriptome} -i creinhardtii ${args}
        """
}