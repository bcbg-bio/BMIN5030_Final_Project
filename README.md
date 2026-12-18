# Whole-blood gene expression in coronary artery disease

**Yizhou Wang · BMIN 5030 Final Project**

This project asks whether whole-blood gene expression differs between people with coronary artery disease (CAD) and asymptomatic controls, and whether three previously studied genes can distinguish individual cases from controls.

**Main finding.** Genes involved in TNF-α signaling through NF-κB showed the strongest enrichment in CAD. The three-gene panel had limited predictive performance, with a best cross-validated ROC AUC of 0.615.

## View the report

Download [5030FINAL_YizhouWang.html](5030FINAL_YizhouWang.html) and open it in a browser to see the figures, R code, results, and references. The [Quarto source](5030FINAL_YizhouWang.qmd) contains the complete analysis.

## Data and study design

The [NCBI GEO dataset GSE42148](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE42148) contains whole-blood microarray measurements from 24 participants. The analysis retained 42,405 probes after excluding control spots and duplicate probe identifiers.

| Clinical group | Participants | Classification |
|---|---:|---|
| Asymptomatic controls | 11 | Control |
| Stable angina | 7 | CAD |
| Myocardial infarction | 6 | CAD |

The primary comparison combined both CAD subgroups. The candidate-gene plots show them separately so readers can examine differences between clinical presentations.

## Analysis and findings

| Figures | Analysis | Finding |
|---|---|---|
| 1a–1b | Log₂ transformation and mean centering | Mean log₂ signals ranged from 5.57 to 6.91 before centering. Subtracting each array’s mean brought it to zero. |
| 2–3 | Principal component analysis and hierarchical clustering | The first two components captured 34.3% of variation. Neither PCA nor clustering of the 25 most variable probes clearly separated the clinical groups. |
| 4a | Differential expression with limma | At a 5% false discovery rate, 29 probes differed between groups. Of these, 19 showed higher expression in CAD and 10 showed lower expression. |
| 4b | Gene set enrichment analysis with fgsea | Of 50 MSigDB Hallmark gene sets, 29 passed the 5% false discovery rate threshold. TNF-α signaling via NF-κB had the highest normalized enrichment score (2.89). |
| 5 | Candidate-gene expression by subgroup | Median S100A12 expression was higher in stable angina and lower in myocardial infarction than in controls. These comparisons were descriptive. |

For pathway analysis, genes were ranked by the moderated t-statistic from limma. When several probes mapped to one gene, the analysis retained the probe with the smallest raw p-value. GSEA used the full ranked list, including genes that did not meet the individual significance threshold.

### How well did the three genes predict CAD?

The predictors were **S100A8, S100A12, and CLEC4E**, selected from the [PREDICT study](https://pmc.ncbi.nlm.nih.gov/articles/PMC3349850/#Tab6) independently of the differential expression results. The models used only these three genes and did not reproduce the full published score.

In leave-one-out cross-validation, each model trained on 23 participants and predicted the remaining participant. Figure 6 shows the ROC curves from all 24 held-out predictions. Sensitivity, specificity, and correct classifications use a score cutoff of 0.50.

| Model | ROC AUC | Sensitivity | Specificity | Correctly classified |
|---|---:|---:|---:|---:|
| Logistic regression | 0.615 | 69.2% | 63.6% | 16/24 |
| Random forest | 0.497 | 61.5% | 54.5% | 14/24 |

The small cohort makes performance estimates uncertain. Differences in blood cell composition or responses to myocardial injury could contribute to the observed expression patterns. A larger independent cohort would help assess whether the findings generalize.

## Reproduce the analysis

1. Install [R](https://cran.r-project.org/) and [Quarto](https://quarto.org/docs/get-started/). In R, install the required packages.

   ```r
   install.packages(c("knitr", "rmarkdown", "ggplot2", "randomForest", "pROC", "BiocManager"))
   BiocManager::install(c("limma", "fgsea"))
   ```

2. Keep the Quarto source and the `images/` folder together. The introduction uses `images/clipboard-407427095.png`. The source downloads the following files if they are missing, so the first run may require internet access.

   - [GSE42148_RAW.tar](https://ftp.ncbi.nlm.nih.gov/geo/series/GSE42nnn/GSE42148/suppl/GSE42148_RAW.tar) contains the microarray data and annotation. Leave the archive intact.
   - [h.all.v2026.1.Hs.symbols.gmt](https://raw.githubusercontent.com/bcbg-bio/BMIN5030/master/DataFiles/h.all.v2026.1.Hs.symbols.gmt) contains the human MSigDB Hallmark gene sets used in the course.

3. From the directory containing the Quarto source, run the following command in a terminal, or open the source in RStudio and select **Render**.

   ```bash
   quarto render 5030FINAL_YizhouWang.qmd --to html
   ```

The command regenerates `5030FINAL_YizhouWang.html`. The analysis sets the random seed to 5030 for model fitting and pathway enrichment.

## Generative AI disclosure
Generative AI was used to assist with brainstorming, code debugging, and grammar and syntax checking throughout this project.
