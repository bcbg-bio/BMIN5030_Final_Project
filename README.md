# M. PABON BMIN5030 Final Project

# Influenza Vaccine Response in FluPRINT

This project examines how the availability of vaccine-response outcomes and baseline immune assays affects which FluPRINT participants can be included in an analysis. Among participants with recorded outcomes, it explores associations between baseline cytokines, a 50-marker immune panel, a selected B-cell population, and antibody response. A related ImmPort study, SDY212, is analyzed separately to examine paired HAI responses in younger and older adults. SDY212 subjects are not assumed to match individual FluPRINT donors.

## Files

- `Final_Project_PABON.qmd` — Quarto source containing the methods, R analysis, figures, and results.
- `Final_Project_PABON.html` — rendered final report.
- `data/fluprint_export.csv` — FluPRINT export used for the coverage and immune-marker analyses.
- `data/raw_data_for_import.zip` — published FluPRINT raw-data archive used to inspect selected HAI source files.
- `data/SDY212-DR68_Tab.zip` — ImmPort SDY212 tabular release used for the separate paired-HAI analysis.

## Reproducing the report

Open `Final_Project_PABON.qmd` in the project directory and render it with Quarto. The report uses R and the `tidyverse` package. Keep the three input files at the paths shown above; the code reads them directly from the `data/` folder. The SDY212 analysis uses the smaller tabular ZIP, not the full ImmPort download.

## Data sources

- Tomic et al. (2019): https://doi.org/10.1038/s41597-019-0213-4
- FluPRINT database: https://doi.org/10.5281/zenodo.3222451
- FluPRINT raw-data archive: https://doi.org/10.5281/zenodo.3213899
- ImmPort SDY212: https://doi.org/10.21430/M37NGTHMDS