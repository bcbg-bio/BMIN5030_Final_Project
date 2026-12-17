# Ambience AI Documentation in the Penn Emergency Departments

BMIN 5030 Final Project, Nikita Paripati

## Overview
An early evaluation of Ambience, an ambient AI documentation tool, in four Penn Medicine emergency departments (HUP, Cedar, PAH, PPMC). Using Epic Clarity data on 111,092 ED provider notes from June to December 2026, the project asks:

1. What is linked to slow note completion?
2. Can we predict which notes are signed before the end of the provider's shift? (logistic regression vs random forest, 10-fold cross-validation)
3. Does note completion time change after a provider starts using Ambience? (within-provider comparison, 15 shifts before vs 15 after)

## Files
- `final_project_template.qmd`: Quarto document with all code and text
- `final_project_template.html`: rendered report

## Data
The raw data are not included in this repository because they contain patient-level EHR data. They were extracted from Epic Clarity through Penn Medicine's Databricks environment and are stored locally only.

## How to render
Open `final_project_template.qmd` in RStudio and click Render. Requires R packages: tidyverse, lubridate, tidymodels, randomForest. The data file path in the first code chunk must point to a local copy of the extract.