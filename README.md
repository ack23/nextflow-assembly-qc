# nextflow-assembly-qc

> BIOL7210 — Workflow Exercise | Ashley Kim

A Nextflow pipeline for bacterial genome QC, assembly, and read metrics. Takes paired-end Illumina FASTQ reads as input and runs three modules: FASTP for read trimming (sequential), then SPAdes for genome assembly and SeqKit for read statistics (parallel).

## Workflow Diagram

![Workflow DAG](results/pipeline_info/dag.png)


[paired FASTQ reads]
|
Module 1: FASTP (QC + trimming)
|
+-------> Module 2: SPAdes (assembly)      ← parallel
|
+-------> Module 3: SeqKit stats (metrics) ← parallel

## Requirements

| Tool | Version |
|------|---------|
| Nextflow | ≥ 25.10.4 |
| Conda | ≥ 24.x |
| OS | macOS (arm64) or Linux |

## Test Data

Paired-end Illumina MiniSeq reads from *Listeria monocytogenes* (NJDA_WGS, SRA accession SRR38158698), downloaded from NCBI SRA. Files are located in `test_data/`:

## Requirements

| Tool | Version |
|------|---------|
| Nextflow | ≥ 25.10.4 |
| Conda | ≥ 24.x |
| OS | macOS (arm64) or Linux |

## Test Data

Paired-end Illumina MiniSeq reads from *Listeria monocytogenes* (NJDA_WGS, SRA accession SRR38158698), downloaded from NCBI SRA. Files are located in `test_data/`:

test_data/
├── listeria_R1.fastq.gz
├── listeria_R2.fastq.gz
└── samplesheet.csv

## Installation

```bash
conda create -n nf -c bioconda nextflow -y
conda activate nf
```

## Usage

```bash
git clone https://github.com/ack23/nextflow-assembly-qc.git
cd nextflow-assembly-qc/nf-core-nextflowassemblyqc

nextflow run main.nf -profile conda \
  --input test_data/samplesheet.csv \
  --outdir results
```

Results will be in the `results/` directory. Runtime on a laptop is under 30 minutes.

## Credits

Written by Ashley Kim as part of BIOL7210 at Georgia Tech.
Built using the [nf-core](https://nf-co.re/) framework with modules for [FASTP](https://github.com/OpenGene/fastp), [SPAdes](https://github.com/ablab/spades), and [SeqKit](https://github.com/shenwei356/seqkit).

An extensive list of references for the tools used by the pipeline can be found in the [`CITATIONS.md`](CITATIONS.md) file.
