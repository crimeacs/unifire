process RUN_SWISSPROT_FASTSCAN {
    label "time_short"
    label "mem_medium"
    label 'unifire_container'
    publishDir { "${outputDir}" }, mode: 'copy', pattern: 'predictions_*.out'

    input:
    path inputFastaPath
    path swissprotFastaPath
    val minIdentity
    val fileName
    val outputFormat
    val outputDir

    output:
    path "${fileName}", emit: predictions
    path "unmatched_for_iprscan.fasta", emit: unmatchedFasta

    script:
    """
    python3 /opt/misc/swissprot/swissprot_fastscan.py \
        -i ${inputFastaPath} \
        -s ${swissprotFastaPath} \
        -o ${fileName} \
        -f ${outputFormat} \
        --min-identity ${minIdentity} \
        --unmatched-fasta unmatched_for_iprscan.fasta
    """

    stub:
    """
    touch ${fileName}
    cp ${inputFastaPath} unmatched_for_iprscan.fasta
    """
}
