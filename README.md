# BMIN 5030 Final Project

## Project Overview

This project examines regional brain volume differences between control and non-control participants using structural brain measurements obtained from FreeSurfer.

The analysis also explores potential sources of variability across participant groups and candidate site families, with a focus on understanding the challenges of data harmonization in biomedical research.

## Dataset

The original dataset contains 612 participants, with structural brain volume measurements from 14 regions across the left and right hemispheres. Following data quality assessment, five participants with invalid zero-valued brain measurements were excluded, resulting in a final analytical dataset of 607 participants.

## Methods

All analyses were performed using R in RStudio.

The project includes:

1. Data import, quality assessment, and cleaning.
2. Exploratory data analysis and visualization.
3. Assessment of candidate site families derived from participant identifiers.
4. Univariate statistical analysis comparing controls and non-controls.
5. Multivariable linear regression adjusting for age, sex, and estimated total intracranial volume.
6. Regression analysis additionally adjusting for candidate site family.

Because verified scanner and acquisition-site metadata were unavailable, formal data harmonization was not performed.

## Repository Files

- `README.md` - Project overview and description of repository contents.
- `final_project_template.qmd` - Quarto report containing the Methods, Results, R code, statistical analyses, and visualizations.
- `final_project_template.html` - Rendered HTML version of the project report.
- `.gitignore` - Git configuration specifying files to exclude from version control.

## Project Status

This repository contains a nearly complete draft of the Methods and Results sections for the BMIN 5030 final project. Additional revisions and interpretations will be incorporated as the project progresses.

