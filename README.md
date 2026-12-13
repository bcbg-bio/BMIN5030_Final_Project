# BMIN5030 Final Project

# Anti-AAV Antibody Eligibility Criteria in Clinical Trials (BMIN5030 Final Project)

**Author:** Naomi Lynch

## Overview

This repository contains the code and report for a BMIN5030 final project examining documented anti-adeno-associated virus (AAV) antibody eligibility criteria across interventional AAV gene therapy clinical trials from the Aggregate Analysis of ClinicalTrials.gov (AACT) database. It evaluates a deterministic regular expression pipeline alongside a locally hosted open-weight LLM (`qwen2.5:7b` via Ollama) and explores variation in documented restrictions and field completeness across trial attributes.

## Where to Start (For Grading)

- **Main Report:** `final_project_report.qmd` (and its rendered HTML output) contains the full narrative, code, tables, figures, sensitivity analysis, and conclusions.
- **Final Analysis Dataset:** `final_aav_analysis.csv` (508 interventional AAV trials with extraction fields and trial metadata) powers the report directly. This is in the data folder.
- **AACT Data Dictionary:** `aact_data_dictionary_2026-11-05.csv` documents the AACT schema/field definitions referenced across the project.

## Repository Structure

- `final_project_report.qmd`: Main Quarto report documenting cohort scoping, validation, heterogeneity analyses, limitations, and conclusions.
- `cohort_screening_v3.R`: Automated candidate screening rules and review/holdout queue generation.
- `finalize_aav_cohort.R`: Combines automated, manual, and recall-audit decisions into the 508-trial cohort and creates the independent holdout set.
- `antibody_regex_frozen.R`: Frozen rule-based clause segmenter and extractor for restriction status, serotypes, numeric thresholds, and assay methods.
- `antibody_llm_benchmark_v2.R` & `antibody_llm_holdout.R`: Local Ollama benchmarking and held-out evaluation scripts.
- `aav_pipeline_revised.R`: End-to-end pipeline / workflow script integrating AACT loading, screening, extraction, and summary checks.
- `.gitignore`: Excludes large raw AACT flat files, temporary/scratch files, and verbose model output logs.

## Reproducibility & Environment Notes

- **Rendering the Report:** Render `final_report.qmd` in R/Quarto (`quarto::quarto_render("final_report.qmd")`). The report reads the finalized 508-trial analysis table so it can be reproduced without needing a live local Ollama server or raw AACT `.txt` dumps.
- **Core R Packages:** `tidyverse`, `knitr`, `readr`, `dplyr`, `tibble`, `lubridate` (plus `httr2`, `jsonlite`, and `ellmer` if running the local Ollama scripts).
- **Scope & Limitations:** All analyses are descriptive and exploratory based on public AACT registry text. Indication and vector groupings are exploratory proxies, and held-out validation reflects a finite sample; findings do not establish causal effects or real-world patient exclusion rates.
