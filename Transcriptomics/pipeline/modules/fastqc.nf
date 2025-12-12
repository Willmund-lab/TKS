process FASTQC {
    tag "FastQC: ${meta}"
    debug "${params.debug}"

    publishDir(
        path: "results/${meta}/FastQC_${task.ext.prefix.toUpperCase()}-trimming",
        mode: "copy",
        overwrite: true,
    )

    input:
        tuple val(meta), path(reads)

    output:
        tuple val(meta), path("*_fastqc.html"), emit: fastqc_html
        tuple val(meta), path("*_fastqc.zip"),  emit: fastqc_zip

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
        fastqc -t ${threads} ${fastqcArgs}
        """
}
