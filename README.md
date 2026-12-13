# Title: Do Sociodemographic Factors Influence Initial Dialysis Modality Pathway Among Peritoneal Dialysis Patients at the University of Pennsylvania?

This Quality Improvement project evaluates sociodemographic factors associated with dialysis initiation pathway among all peritoneal dialysis (PD) patients treated at the University of Pennsylvania PD clinics in 2025, comparing patients who started with PD (PD-first) versus those who transitioned to PD from hemodialysis (PD-switch).

Data were obtained from a de-identified registry developed for a quality improvement initiative approved by the University of Pennsylvania Institutional Review Board on March 11, 2025.

# Repository Structure

├──   README.md                    # Project overview and documentation

├──    final_project_juan dec 2026.qmd   # Quarto file containing data processing, analysis, and visualization code

├──    final_project_juan dec 2026.html   # html file rendered from qmd file

└── figures/                     # Maps and visualizations generated from the analysis

# Methods
Retrospective cohort study (n = 87 PD patients)
Data sources: EPIC and CMS-2728
Statistical analyses:
t-tests
Chi-square/Fisher's exact tests
Logistic regression
Geographic ZIP-code analysis

# Key Findings
58 patients (67%) were PD-first and 29 (33%) were PD-switch.
Race was the only independent predictor of dialysis initiation pathway.
White patients had significantly lower odds of PD-switch than Black patients (aOR 0.17, 95% CI 0.03–0.76; p = 0.031).
Age, sex, employment status, prior nephrology care, nephrologist, and neighborhood income were not significantly associated with modality pathway.

# Conclusion
Among 87 PD patients at the University of Pennsylvania, race was the only independent predictor of dialysis initiation pathway after multivariable adjustment. White patients had approximately 83% lower odds of PD-switch compared with Black patients (aOR 0.17, 95% CI 0.03-0.76; p=0.031).

However, race should not be interpreted as a causal biological predictor of dialysis initiation pathway. The observed association may reflect unmeasured structural, socioeconomic, and healthcare access factors.

Future quality improvement efforts should focus on identifying and addressing barriers to PD-first initiation among Black patients, including earlier CKD education, timely PD access placement, and targeted outreach before dialysis initiation.

# Data Availability

The dataset used for this quality improvement project contains protected health information and is not publicly available. No patient-level data are included in this repository. The repository contains only the analytical code, project documentation, and derived figures necessary to reproduce the workflow within an appropriately governed environment.

# Author
Juan D. Salcedo-Betancourt, MD
University of Pennsylvania

# License
Educational project completed for BMIN5030 Clinical Informatics.
