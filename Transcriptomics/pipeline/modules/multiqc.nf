process MULTIQC { 
    tag "MultiQC: ${meta}"
    debug "${params.debug}" 

    publishDir(
        path: "results/${meta}/MultiQC_Combined-QC-report",
        mode: "copy",
        overwrite: true,
        saveAs: { filename -> "${meta}_${filename}" }
    )

    input:
        tuple val(meta), path('logs/*') 
        path config
    
    output:
        path "multiqc_report.html", emit: html
        path "multiqc_data", emit: data
    
    script:
        """
        multiqc --config ${config} .
        """
}