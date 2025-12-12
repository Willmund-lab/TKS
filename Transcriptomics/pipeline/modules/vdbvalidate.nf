process SRATOOLS_VDBVALIDATE {
    tag "Validate SRA: ${meta}"
    debug "${params.debug}"

    input:
        tuple val(meta), path(reads)

    output:
        tuple val(meta), path(reads)       , emit: reads
    
    script: 
        """
        vdb-validate ${reads} 
        """
}