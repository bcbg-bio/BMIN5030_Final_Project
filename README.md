# Anti-AAV Antibody Eligibility Criteria in Clinical Trials (BMIN5030 Final Project)

**Author:** Naomi Lynch

## Overview

This repository contains the code and report for a BMIN5030 final project examining documented anti-adeno-associated virus (AAV) antibody eligibility criteria across interventional AAV gene therapy clinical trials from the Aggregate Analysis of ClinicalTrials.gov (AACT) database.

The project compares a deterministic regular expression pipeline with locally hosted open-weight large language models (LLMs) via Ollama and explores variation in documented antibody restrictions and field completeness across trial attributes.

Specifically, the extraction pipelines identify four primary fields from unstructured eligibility criteria:

- Presence of an anti-AAV antibody eligibility restriction
- Explicitly named AAV serotype(s) or capsid(s)
- Numeric antibody titer or threshold
- Explicitly named antibody assay methodology

Supporting eligibility text is also retained to facilitate interpretation and manual verification.

## Where to Start (For Grading)

- **Main Report:** `final_report.qmd` (and its rendered HTML output) contains the full narrative, code, tables, figures, sensitivity analysis, and conclusions.
- **Final Analysis Dataset:** `final_aav_analysis.csv` (508 interventional AAV trials with extraction fields and trial metadata) powers the report directly. This is located in the data folder.
- **AACT Data Dictionary:** `aact_data_dictionary_2026-11-05.csv` documents the AACT schema and field definitions referenced across the project.

**Rendering the Report:** From the project root directory, run `quarto render final_report.qmd --to html` in the Terminal. The report reads the finalized 508-trial analysis dataset located in `aav_outputs/final_aav_analysis.csv`. Reproducing the report does not require a running Ollama server, raw AACT database files, or rerunning the extraction pipelines. A rendered HTML version is also provided for convenience.

## Project Workflow

1. **Cohort identification:** Integrate nine AACT relational tables using NCT identifiers and conduct a broad search for potentially relevant AAV trials.
2. **Cohort screening:** Develop automated screening rules using a manually reviewed development sample, manually adjudicate ambiguous candidates, and evaluate automatic screening decisions on an independent sample. Conduct an additional targeted recall audit.
3. **Extraction development:** Refine the regex pipeline and compare three locally hosted LLMs (Llama 3.2 1B, Llama 3.2 3B, and Qwen 2.5 7B) using a 50-trial development sample.
4. **Independent validation:** Freeze the regex rules and selected LLM prompt/settings before evaluating both methods against manually annotated holdout data.
5. **Full-cohort extraction:** Apply the selected regex pipeline to all 508 included trials.
6. **Clinical analysis:** Examine variation in documented antibody restrictions and reporting completeness across trial characteristics.

## Key Findings

- Of 674 initially identified candidate trials, 508 met the final cohort inclusion criteria.
- Both the frozen regex pipeline and Qwen 2.5 7B achieved an F1 score of 87.5% for restriction detection on the independent holdout sample (48 evaluable trials).
- The regex pipeline was selected for full-cohort extraction based on comparable held-out performance, interpretability, and computational efficiency.
- Anti-AAV antibody eligibility restrictions were detected in 191 of 508 trials (37.6%).
- Among trials with detected restrictions, 85.9% had an explicitly named serotype or capsid identified, 60.2% had a numeric threshold identified, and 18.8% had an assay methodology identified.

These findings reflect information detected in publicly documented eligibility criteria, rather than confirmed clinical screening practices.

## Repository Structure

- `final_report.qmd`: Main Quarto report documenting cohort scoping, validation, heterogeneity analyses, limitations, and conclusions.
- `aav_pipeline_revised.R`: Working development script documenting AACT data integration, candidate identification, preliminary experiments, validation, and full-cohort extraction. Earlier experimental approaches are retained for methodological transparency. This script is intended as a record of the analytical development process rather than a standalone, sequential reproduction script.
- `cohort_screening_v3.R`: Finalized automated candidate screening rules and manual review/holdout queue generation.
- `finalize_aav_cohort.R`: Combines automated, manual, and recall-audit decisions into the 508-trial cohort and creates the independent antibody extraction holdout set.
- `antibody_regex_frozen.R`: Frozen rule-based clause segmenter and extractor for restriction status, serotypes, numeric thresholds, assay methods, and supporting evidence.
- `antibody_llm_benchmark_v2.R`: Few-shot development benchmark comparing three locally hosted LLMs.
- `antibody_llm_holdout.R`: Independent evaluation of the selected LLM (`qwen2.5:7b`) using the finalized prompt and generation settings.
- `.gitignore`: Excludes large raw AACT flat files and temporary/scratch files.

The repository also contains derived datasets, manual annotations, model predictions, and validation outputs supporting the analyses presented in the final report.

## Reproducibility & Environment Notes

- **Rendering the Report:** Render `final_report.qmd` in R/Quarto (`quarto::quarto_render("final_report.qmd")`). The report reads the finalized 508-trial analysis table so it can be reproduced without needing a live local Ollama server or raw AACT `.txt` dumps.
- **Data Source:** AACT is a publicly available relational database maintained by the Clinical Trials Transformation Initiative (CTTI). Raw data can be obtained from [AACT](https://aact.ctti-clinicaltrials.org/).
- **Core R Packages:** `tidyverse`, `knitr`, `readr`, `dplyr`, `tibble`, and `lubridate`. The finalized Ollama benchmarks additionally require `httr2` and `jsonlite`. Earlier exploratory LLM code uses `ellmer`.
- **Local LLM Execution:** The benchmark scripts require Ollama to be running locally with the specified models downloaded. All inference is performed locally, without external LLM API calls.
- **Model Reproducibility:** Prompts, JSON schemas, generation settings, model digests, Ollama versions, and input dataset checksums are recorded in configuration files. Individual predictions are saved to allow interrupted benchmarks to resume.
- **Frozen Extraction Methods:** The regex rules and selected LLM prompt/settings were held constant following development and were not modified in response to independent holdout results.
- **Running Scripts:** Scripts are intended to be run from the project root. Existing manual annotations and saved benchmark outputs should be preserved when rerunning individual workflow stages.

## Scope & Limitations

All analyses are descriptive and exploratory, based on publicly available AACT registry text. Conservative cohort inclusion rules may have excluded relevant trials whose vector platform was not explicitly documented. Extraction sensitivity is imperfect, and validation relies on a relatively small, single-reviewer reference sample.

"Not stated" indicates that information was not identified by the extraction pipeline; it does not establish that the corresponding clinical requirement is absent.

Indication and vector groupings are exploratory proxies. Findings do not establish causal effects, actual clinical screening practices, or real-world patient exclusion rates.

## Acknowledgments

Thank you to Dr. Juliana Small and Dr. Lindsey George at the Children's Hospital of Philadelphia (CHOP) for their guidance in refining the clinical scope, extraction objectives, and methodological approach of this project.
