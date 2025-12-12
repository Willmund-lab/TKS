/*
process FALCO {
    tag "FALCO QC: ${meta}"
    debug "${params.debug}"

    publishDir(
        path: "results/${meta}/FastQC_${task.ext.prefix.toUpperCase()}-trimming",
        mode: "copy",
        overwrite: true,
    )

    input:
        tuple val(meta), path(reads)

    output:
        tuple val(meta), path("*_fastqc_report.html"), emit: fastqc_html
        tuple val(meta), path("*_fastqc_data.txt"),  emit: fastqc_data

    script:
        def threads = task.ext.thr ?: 1
        def suffix = task.ext.prefix ? "_${task.ext.prefix}" : ""
        def files  = (reads instanceof Path) ? [reads] : reads

        // Keep only R1/R2: *_1.fastq(.gz) or *_2.fastq(.gz)
        def pairs = files.findAll { it.name ==~ /.+_(?:1|2)\.fastq(?:\.gz)?$/ }
            .collect { f ->
                def m = (f.name =~ /_(1|2)\.fastq(\.gz)?$/)[0]
                def mate = m[1]                           // "1" or "2"
                def ext  = m[2] ? ".fastq.gz" : ".fastq"  // preserve compression
                [ f, "${meta}_${mate}${suffix}${ext}" ]
            }

        def cpLines    = pairs.collect { src, dst -> "ln -sf \"${src}\" \"${dst}\"" }.join('\n')
        def fastqcArgs = pairs.collect { _src, dst -> "\"${dst}\"" }.join(' ')

        """
        ${cpLines}
        falco -t ${threads} ${fastqcArgs}
        """
}
*/

process FALCO {
    tag "FALCO QC: ${meta}"
    debug "${params.debug}"

    publishDir(
        path: "results/${meta}/FastQC_${task.ext.prefix.toUpperCase()}-trimming",
        mode: "copy",
        overwrite: true,
    )

    input:
        tuple val(meta), path(reads)

    output:
        tuple val(meta), path("*fastqc_report.html"), emit: fastqc_html
        tuple val(meta), path("*fastqc_data.txt"),  emit: fastqc_data
        tuple val(meta), path("*summary.txt"),  emit: summary

    script:
        def threads = task.ext.thr ?: 1
        def suffix  = task.ext.prefix ? "_${task.ext.prefix}" : ""
        def files   = (reads instanceof Path) ? [reads] : reads

        // All FASTQ files (gz or not)
        def fastqs  = files.findAll { it.name ==~ /.+\.fastq(?:\.gz)?$/ }

        // Detect if we have paired-end files (with _1/_2) or single-end
        def hasPairs = fastqs.any { it.name ==~ /.+_(?:1|2)\.fastq(?:\.gz)?$/ }

        // Build [src, dst] pairs for symlinking
        def pairs = hasPairs ?
            fastqs.findAll { it.name ==~ /.+_(?:1|2)\.fastq(?:\.gz)?$/ }
                  .collect { f ->
                      def m    = (f.name =~ /_(1|2)\.fastq(\.gz)?$/)[0]
                      def mate = m[1]                           // "1" or "2"
                      def ext  = m[2] ? ".fastq.gz" : ".fastq"  // preserve compression
                      [ f, "${meta}_${mate}${suffix}${ext}" ]
                  }
            :
            // Single-end case: no _1/_2 in name
            fastqs.findAll { !(it.name ==~ /.+_(?:1|2)\.fastq(?:\.gz)?$/) }
                  .collect { f ->
                      def ext = f.name.endsWith(".gz") ? ".fastq.gz" : ".fastq"
                      [ f, "${meta}${suffix}${ext}" ]
                  }

        def cpLines    = pairs.collect { src, dst -> "ln -sf \"${src}\" \"${dst}\"" }.join('\n')
        def fastqcArgs = pairs.collect { _src, dst -> "\"${dst}\"" }.join(' ')

        if (hasPairs){
            """
            ${cpLines}
            falco -t ${threads} ${fastqcArgs}
            """
        } else{
            """
            ${cpLines}
            falco -t ${threads} ${fastqcArgs} -data-filename ${meta}${suffix}_fastqc_data.txt -report-filename ${meta}${suffix}_fastqc_report.html -summary-filename ${meta}${suffix}_summary.txt
            """
        }

        
}
