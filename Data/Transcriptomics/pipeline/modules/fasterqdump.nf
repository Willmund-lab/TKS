process SRATOOLS_FASTERQDUMP {
    tag "Extract fastq: ${meta}"
    debug "${params.debug}"

    input:
        tuple val(meta), path(reads)
        
    output:
        tuple val(meta), path("${meta}*.fastq")       , emit: reads

    script: 
        """
        fasterq-dump --split-3 ${reads} 1>&2
        """
}