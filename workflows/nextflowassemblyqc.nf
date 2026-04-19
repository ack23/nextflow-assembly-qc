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
    //
    // MODULE 1: Run FASTP (trimming + QC)
    //
    FASTP (
        ch_samplesheet.map { meta, reads -> [ meta, reads, [] ] },
        false,
        false,
        false
    )
    //
    // MODULE 2: Run SPADES (assembly) - sequential from FASTP
    //
    SPADES (
        FASTP.out.reads.map { meta, reads -> [ meta, reads, [], [] ] },
        [],
        []
    )
    //
    // MODULE 3: Run SEQKIT STATS (read metrics) - parallel with SPADES
    //
    SEQKIT_STATS (
        FASTP.out.reads
    )
}
/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    THE END
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/