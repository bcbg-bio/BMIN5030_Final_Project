# BMIN5030 Final Project: Depressive and Anxiety Symptoms in Relation to Memory and Executive Functioning

**Author:** Fiona Shen

## Project Overview

This project examines whether depressive and anxiety symptom severity is associated with memory and executive-function performance among healthy adults.

Depression and anxiety frequently co-occur and may have overlapping associations with cognitive functioning. This project investigates the independent associations of depressive and anxiety symptoms with cognitive performance, focusing on memory and executive functioning.

## Research Questions

1. Is depressive symptom severity (PHQ-9) associated with memory and executive-function performance?
2. Is anxiety symptom severity (GAD-7) associated with memory and executive-function performance?
3. Does each symptom measure remain associated with cognitive performance after accounting for the other, as well as age and sex?

## Dataset

This project uses the publicly available **NIMH Healthy Research Volunteer Dataset** (OpenNeuro ds005752, version 2.1.0).

- [OpenNeuro Dataset (Version 2.1.0)](https://openneuro.org/datasets/ds005752/versions/2.1.0)

Four phenotype tables were used:

- **PHQ-9 (`phq9.tsv`):** Depressive symptom severity
- **GAD-7 (`gad7.tsv`):** Anxiety symptom severity
- **NIH Toolbox (`nih_toolbox.tsv`):** Picture Sequence Memory and Flanker Inhibitory Control and Attention scores
- **Demographics (`demographics.tsv`):** Age and sex

## Methods and Analysis

Data preprocessing and statistical analyses were conducted in R.

The analysis included:

- Calculating total PHQ-9 and GAD-7 scores
- Combining questionnaire, cognitive, and demographic data by participant ID and visit
- Restricting the analysis to baseline visits and conducting complete-case analysis
- Descriptive statistics and scatterplot visualizations
- Pearson and Spearman correlation analyses
- Multiple linear regression models examining the independent associations of PHQ-9 and GAD-7 with memory and executive functioning, adjusting for age and sex
- Exploratory analyses using clinical screening thresholds for depression and anxiety

## Key Findings

Neither depressive nor anxiety symptom severity showed statistically significant associations with memory or executive-function performance in the final sample of 89 participants.

Participants generally reported low levels of depressive and anxiety symptoms, resulting in restricted variability in symptom scores. This may have limited the ability to detect associations.