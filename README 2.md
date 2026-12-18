# Trends in Childhood Vaccination Across a Pediatric Primary Care Network, 2016–2026

**BMIN 5030 — Final Project | University of Pennsylvania**  
**Author:** Shreeansha Bhattarai  
**December 2026**

## Project overview

This retrospective cohort study examines completion of routine childhood vaccination by 24 months of age among children receiving care within the Children's Hospital of Philadelphia (CHOP) Primary Care Network. The study uses electronic health record data to characterize changes in vaccination completion over time and investigate disparities associated with race, ethnicity, insurance status, neighborhood opportunity, and primary care clinic.

The evaluable cohort includes 130,485 children across 27 primary care clinics. The complete-case analytical cohort includes 129,970 children. Data from 2026 represent a partial assessment year, through August 6, 2026.

## Research objectives

1. Describe annual trends in childhood vaccination completion from 2016 to 2026.
2. Examine vaccination completion across demographic, socioeconomic, and clinic-level characteristics.
3. Estimate adjusted associations while accounting for clustering within primary care clinics.
4. Evaluate the ability of routinely available patient and clinic characteristics to predict incomplete vaccination in subsequent assessment years.

## Analytical approach

The analysis was conducted in R and documented using R Markdown. It incorporates:

- Data cleaning, missingness assessment, and analytical cohort construction.
- Descriptive statistics and stratified visualizations of vaccination trends.
- Multivariable mixed-effects logistic regression with a clinic-level random intercept.
- Adjusted odds ratios, relative risks, predicted probabilities, and absolute probability differences derived from the primary regression model.
- Quantification of between-clinic heterogeneity using the intraclass correlation coefficient and median odds ratio.
- Exploratory random forest classification compared with a mixed-effects logistic regression benchmark using temporal validation (training: 2016–2023; validation: 2024–2025).
- Predictive performance assessment using ROC curves, AUC, Brier scores, calibration, and permutation variable importance.

## Key findings

- Overall vaccination completion was 88.75%.
- Adjusted vaccination completion declined from 91.40% in 2016 to 84.67% in 2025, a decrease of 6.74 percentage points.
- Differences in vaccination completion persisted across insurance, racial, and neighborhood opportunity groups after adjustment for measured characteristics.
- Both predictive models demonstrated modest discrimination (AUC approximately 0.63), and the random forest did not meaningfully outperform the regression benchmark.

These findings describe associations within the study population and should not be interpreted as causal effects.

## Repository structure

```text
.
├── README.md
├── BMIN5030_Final_Project.Rmd
├── BMIN5030_Final_Project.html
├── Tables/
└── figures/
```

| File or directory | Description |
| --- | --- |
| [BMIN5030_Final_Project.Rmd](BMIN5030_Final_Project.Rmd) | Source report containing the introduction, documented R code, methodology, analyses, interpretation, discussion, conclusion, and references. |
| [BMIN5030_Final_Project.html](BMIN5030_Final_Project.html) | Rendered scientific and computational report containing the analytical outputs, tables, and visualizations. |
| [Tables/](Tables/) | Exported aggregate statistical tables. |
| [figures/](figures/) | Exported figures illustrating descriptive trends, regression results, and predictive model performance. |

## Viewing the report and reproducibility

Download the HTML file and open it in a web browser to view the completed report without running the code or accessing the underlying dataset.

The R Markdown file documents the analytical workflow. It uses the following principal R packages: `dplyr`, `tidyr`, `readr`, `stringr`, `forcats`, `purrr`, `gtsummary`, `ggplot2`, `scales`, `Polychrome`, `lme4`, `broom.mixed`, `ranger`, and `pROC`.

Full computational reproduction requires authorized access to the restricted analytical dataset (`Vaccination_Analytic_Data.csv`) within the appropriate secure research environment. The dataset is **not included** in this repository. Authorized users with access to the required data and R packages may render the source document using:

```r
rmarkdown::render("BMIN5030_Final_Project.Rmd")
```

## Data availability and confidentiality

Electronic health record data were obtained through the Arcus data repository at CHOP and processed within a secure research environment. Direct patient identifiers were removed from the analytical dataset, and clinic labels were randomized to preserve the hierarchical structure while reducing identification risk.

Patient-level data, original clinic identifiers, linkage keys, and other restricted information are not distributed through this repository. Publicly shared results are limited to aggregate outputs permitted under applicable institutional data-sharing and disclosure requirements. Access to the original data is subject to CHOP authorization.

## Acknowledgments

I gratefully acknowledge Dr. Jeffrey Gerber, Dr. Yun Li, Dr. Torsten Joerger, and Ziyi Wang for their mentorship, guidance, and support throughout this project.

This project was completed for BMIN 5030 at the University of Pennsylvania. The complete reference list is provided in the accompanying scientific report.
