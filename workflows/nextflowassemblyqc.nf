/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    IMPORT MODULES / SUBWORKFLOWS / FUNCTIONS
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/
include { FASTP        } from '../modules/nf-core/fastp/main'
include { SPADES       } from '../modules/nf-core/spades/main'
include { SEQKIT_STATS } from '../modules/nf-core/seqkit/stats/main'

/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    RUN MAIN WORKFLOW
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/
workflow NEXTFLOWASSEMBLYQC {
    take:
    ch_samplesheet // channel: samplesheet read in from --input

    main:
    ch_versions = Channel.empty()

    //
    // MODULE 1: Run FASTP (trimming + QC)
    //
    FASTP (
        ch_samplesheet,
        [],   // adapter fasta
        false, // discard trimmed fails
        false, // save trimmed fails
        false  // save merged
    )
    ch_versions = ch_versions.mix(FASTP.out.versions.first())

    //
    // MODULE 2: Run SPADES (assembly) - sequential from FASTP
    //
    SPADES (
        FASTP.out.reads.map { meta, reads -> [ meta, reads, [], [] ] },
        [],
        []
    )
    ch_versions = ch_versions.mix(SPADES.out.versions.first())

    //
    // MODULE 3: Run SEQKIT STATS (read metrics) - parallel with SPADES
    //
    SEQKIT_STATS (
        FASTP.out.reads
    )
    ch_versions = ch_versions.mix(SEQKIT_STATS.out.versions.first())

    emit:
    versions = ch_versions
}

/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    THE END
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/