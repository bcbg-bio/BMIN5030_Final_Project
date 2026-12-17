# Reanalysis of a genome-wide CRISPR screen for regulators of NMD

**BMIN5030 Final Project — Meijie (Maggie) Pan**

This repository contains my reanalysis of the genome-wide CRISPR knockout screen published by
[Zhu et al., *Cell Reports* 2020](https://doi.org/10.1016/j.celrep.2020.107895), which searched for
genetic regulators of nonsense-mediated mRNA decay (NMD).

Starting from the raw sequencing reads rather than the authors' processed tables, I reran the whole
pipeline — sgRNA counting, quality control, hit calling, pathway enrichment, GSEA and a targeted
statistical test — and asked three questions:

1. Can the published findings be reproduced from the raw data?
2. Can we find other candidates?
3. What do the coverage and replicate statistics imply for the design of my own screen?

The screen used two fluorescent reporters: **PTC231**, whose transcript is degraded by NMD, and
**PTC35**, which carries a premature stop codon that NMD does not recognize and therefore serves as
a control. Eight FASTQ files (2 reporters × sorted/unsorted × 2 replicates) were counted against the
Brunello library (77,441 sgRNAs). Using a positive-selection FDR < 0.05 and log₂ fold change > 1,
I recovered 86 PTC231 hits and 43 PTC35 hits, 19 of them shared.

## Data

The raw reads are public and are **not stored in this repository** because of their size (~4.2 GB):

- GEO accession [GSE144162](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE144162)
- SRA BioProject [PRJNA602918](https://www.ncbi.nlm.nih.gov/Traces/study/?acc=PRJNA602918)

Intermediate count tables and enrichment results are likewise kept out of the repository. Every
figure and number they produce is already embedded in the rendered HTML report, which is
self-contained.

## Files

| File | What it is |
| --- | --- |
| `final_project_Pan.html` | **The report.** Self-contained rendered output — open this first. All code, figures and results are embedded. |
| `final_project_Pan.qmd` | Quarto source of the report: Methods and Results in eight matching steps, from data acquisition to the Fisher's exact test. |
| `2.1 mageck-python-test.py` | Test-run script that probes each FASTQ for its sgRNA trimming offsets before the full count. |
| `2.2 mageck-full-read.sh` | The full `mageck count` command over all eight FASTQ files, with the trimming lengths set manually (`--trim-5 17–31`). |
| `BMIN5030_Final_Project.Rproj` | RStudio project file. |
| `.gitignore` | Excludes the raw reads, intermediate outputs and the local MAGeCK installation. |

The counting step lives in the two scripts above rather than in the `.qmd`, because MAGeCK runs on
the command line; the corresponding chunk in the report is marked `eval: false` and reloads the
saved output instead.

## Reproducing

Use the R code. Everything from R contains my original counting steps (so it's not completely 'scrach'). But you can use the code to regenerate most of the results.

To rerun the analysis from scratch: download the eight FASTQ files from SRA into `data/raw/`
together with the Brunello library file, run `2.1 mageck-python-test.py` and then
`2.2 mageck-full-read.sh` to produce the count tables, and render the `.qmd`. MAGeCK v0.5.9.5 was
used for counting and testing; the R analysis uses clusterProfiler, ReactomePA, org.Hs.eg.db,
enrichplot and the tidyverse.
