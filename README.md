# Radiation Dose Across Photon-Counting and Conventional CT Scanners

**BMIN 5030: Data Science for Biomedical Informatics — Final Project**
Kaviya Muralidharan, University of Pennsylvania

## Overview

This project examines how patient factors, especially body mass index (BMI), relate to CT
radiation dose, and whether this relationship differs between photon-counting CT (PCCT) and
conventional energy-integrating detector CT (EID-CT). Using dose-monitoring records, I 
compared CTDIvol for abdomen/pelvis CT exams across scanner types and used
multivariable linear regression to model dose as a function of scanner type, procedure, BMI,
age, and sex, including interactions.

This project was developed with guidance from Dr. Ali Dhanaliwala (Department of Radiology,
University of Pennsylvania), whose research compares PCCT and conventional CT in patients
with obesity.

## Repository Contents

`final_project.qmd` -- Quarto report with all code, methods, results, and conclusions.

`final_project.html` -- Rendered html final report (open in a web browser).

`README.md` -- This file.

`.gitignore` -- Excludes the data file and R workspace files from the repository that are not neccessary/private.

## Data Availability

The analysis uses de-identified CT dose records from DoseTrack (Penn Medicine), provided by
Penn Radiology. Because these are clinical data, **the dataset is not included in this
repository**. The code in `final_project.qmd` expects the data file (`Demo_data.xlsx`) to be
in the project folder.

## Software

R with the following packages: `tidyverse`, `readxl`, `broom`, `modelsummary`.
To reproduce the report, place the data file in the project folder, open
`BMIN_Final_Project.Rproj` in RStudio, and render `final_project.qmd`.