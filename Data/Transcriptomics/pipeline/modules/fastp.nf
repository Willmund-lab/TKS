process FASTP {
  tag "Fastp: ${meta}"
  debug "${params.debug}"

  publishDir(
    path: "results/${meta}/fastp_Read-trimming",
    mode: "copy",
    overwrite: true,
    pattern: "*.{json,html}"
  )

  input:
    tuple val(meta), path(reads)

  output:
    tuple val(meta), path("*_trimmed*.fastq.gz"), emit: reads
    tuple val(meta), path("${meta}.fastp.json"),  emit: json
    tuple val(meta), path("${meta}.fastp.html"),  emit: html

  script:
    def files  = (reads instanceof List) ? reads : [reads]
    // Match common patterns, specifically _1|_2 from fasterq-dump
    def r1 = files.find { it.getFileName().toString() ==~ /.*(?:_R?1|_1)\.f(?:ast)?q(\.gz)?$/ }
    def r2 = files.find { it.getFileName().toString() ==~ /.*(?:_R?2|_2)\.f(?:ast)?q(\.gz)?$/ }

    // If no explicit R1 match in SE mode, fall back to the first file
    if( !r1 && files ) r1 = files[0]

    def isPE   = (r1 && r2)
    def prefix = task.ext.prefix ?: "${meta}"

    if( isPE ) {
      """
      echo "Mode: paired-end (R1=${r1}, R2=${r2})"
      fastp \
        -i "${r1}" \
        -I "${r2}" \
        -o "${prefix}_trimmed_1.fastq.gz" \
        -O "${prefix}_trimmed_2.fastq.gz" \
        --json "${meta}.fastp.json" \
        --html "${meta}.fastp.html" \
        --detect_adapter_for_pe
      """
    } else {
      """
      echo "Mode: single-end (R1=${r1})"
      fastp \
        -i "${r1}" \
        -o "${prefix}_trimmed.fastq.gz" \
        --json "${meta}.fastp.json" \
        --html "${meta}.fastp.html"
      """
    }
}
