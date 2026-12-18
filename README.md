# Environmental TCE Exposure, Social Vulnerability, and Cognitive Difficulty in Pennsylvania

**BMIN5030 Final Project** · Michael Condiff

## Overview

This project asks whether environmental exposure to trichloroethylene (TCE), an industrial solvent and common groundwater contaminant, is associated with cognitive difficulty across Pennsylvania census tracts after accounting for social vulnerability.

Using only publicly available data, I built three tract-level TCE exposure measures, each reflecting a different exposure pathway:

- **Water:** TCE detections at monitoring sites from the EPA/USGS Water Quality Portal (2000-2020)
- **Superfund:** distance from each tract's population-weighted center to the nearest Superfund site with TCE as a contaminant of concern (EPA SEMS, via the Envirofacts API)
- **Air:** modeled TCE exposure concentrations from EPA's 2020 AirToxScreen

The outcome is the percentage of adults aged 18-64 reporting a cognitive difficulty in the American Community Survey (2018-2022), from table B18104. The analytic sample is 3,378 of Pennsylvania's 3,445 tracts.

## What the analysis does

1. **Validates the exposure measures** against the Superfund list before testing any health association, since a null result is uninterpretable if the exposure variables are noise.
2. **Compares exposed and unexposed tracts** on social vulnerability and urbanicity (Table 1).
3. **Fits nested weighted regressions** for each exposure: crude, plus social vulnerability, plus urbanicity, then all three exposures together, with heteroskedasticity-robust standard errors.
4. **Tests the surviving association** with county fixed effects, so tracts are compared only against others in their own county.
5. **Accounts for spatial dependence** with a queen-contiguity spatial error model.
6. **Drops the linearity assumption** with a random forest fitted with and without the exposures, validated by spatial block cross-validation.

## Main findings

**No association between TCE exposure and cognitive difficulty.** None of the three measures predicted higher cognitive difficulty after adjustment. Crude associations were explained by social vulnerability and by differences between counties: the Superfund distance estimate fell from 0.38 to 0.07 percentage points (p = 0.74) once county fixed effects were added. The exposures alone explained under 1% of the variation between tracts; social and economic conditions explained about 37%. A random forest with spatial block cross-validation reached the same conclusion without assuming linearity (RMSE 3.274 without the exposures, 3.275 with them).

**The exposure measures work.** Within 1 km of a TCE Superfund site, 88% of water monitoring sites ever detected TCE; beyond 10 km, 1.4% did. Every result above the 5 µg/L drinking water standard was within 5 km of a site. The null result is therefore a limitation of the outcome and the scale, not of the exposure data.

**Airborne TCE comes from operating industry, not legacy sites.** Pennsylvania's three modeled air hotspots do not coincide with Superfund sites. They sit on three operating facilities that together reported 86 tons of TCE released in 2020. This distinction matters for interpretation: AirToxScreen models outdoor air from a reported emissions inventory that contains no Superfund sites, so the vapor intrusion pathway is outside its scope by construction.

**Exposure is unevenly distributed.** Tracts with TCE detected in water were far more urban (median 3,134 vs 78 people per km²), more racially and ethnically diverse (33% vs 9% minority), and had more poverty and unemployment than monitored tracts without a detection.

A planned next step is a phenome-wide association study (PheWAS) linking these tract-level exposure measures to Penn Medicine BioBank participants, testing diagnosed conditions rather than a survey measure.

## Repository contents

| File or folder | Description |
|---|---|
| `tce_cognitive_difficulty_pa.qmd` | The full report: data retrieval, cleaning, exposure construction, analysis, and write-up. All code is in this file. |
| `tce_cognitive_difficulty_pa.html` | Rendered report, self-contained |
| `final_project.R` | Earlier standalone script for the Superfund and AirToxScreen exposures. Superseded by the `.qmd`; kept for reference only. |
| `data/raw/` | Downloaded source data and cached query results (created on first render; see below) |
| `data/processed/` | Tract-level outputs: exposure measures, the analytic dataset, and the AirToxScreen facility table |
| `README.md` | This file |

The report is organized as Overview, Introduction, Methods, Results, Conclusion, References, and an appendix holding the data-validation checks.

## Data sources

| Source | What it provides |
|---|---|
| [Water Quality Portal](https://www.waterqualitydata.us/) | TCE sample results and monitoring site locations, Pennsylvania, 2000-2020 |
| [EPA Envirofacts SEMS tables](https://www.epa.gov/enviro/envirofacts-data-service-api) | Superfund sites and their contaminants of concern |
| [EPA AirToxScreen 2020](https://www.epa.gov/AirToxScreen/2020-airtoxscreen-assessment-results) | Block-level modeled TCE exposure concentrations (EPA Region 3) and the facility emissions inventory |
| [U.S. Census Bureau ACS 2018-2022](https://www.census.gov/programs-surveys/acs) | Cognitive difficulty (table B18104) and social vulnerability measures, via `tidycensus` |
| [2020 Decennial Census](https://www.census.gov/programs-surveys/decennial-census/decade/2020/2020-census-main.html) | Block populations (for weighting) and tract centers of population |
| [TIGER/Line shapefiles](https://www.census.gov/geographies/mapping-files/time-series/geo/tiger-line-file.html) | 2020 tract and state boundaries, via `tigris` |

No individual-level or protected health data are included in this repository.

## Reproducing the analysis

1. **Install R packages** (once, in the R console):

   ```r
   install.packages(c("tidyverse", "sf", "tigris", "tidycensus", "dataRetrieval",
                      "ggspatial", "readxl", "janitor", "gtsummary", "sandwich",
                      "lmtest", "broom", "spdep", "spatialreg", "knitr",
                      "tidymodels", "spatialsample", "ranger"),
                    type = "binary")
   ```

2. **Set up a Census API key** (free, from <https://api.census.gov/data/key_signup.html>):

   ```r
   tidycensus::census_api_key("YOUR_KEY", install = TRUE)
   ```

   Restart R afterward. The key is stored in your `.Renviron` file and should never be committed to the repository.

3. **Open the RStudio project** and render `tce_cognitive_difficulty_pa.qmd` (Ctrl+Shift+K).

The first render downloads all source data and may take several minutes; the spatial error model and the random forest are the slowest steps. Every download and query result is saved under `data/raw/` and `data/processed/`, and later renders read the saved copies instead of downloading again. To refresh a data source, delete its saved file and render again.

Note that `tidymodels_prefer()` in the machine learning section activates the `conflicted` package. Calls that would otherwise be ambiguous are namespace-qualified (`dplyr::lag`, `base::intersect`) so that chunks run correctly in any order.

## Notes on data files and Git

Some downloaded files are large (the unzipped AirToxScreen Region 3 file in particular) and may exceed GitHub's file size limit. Because the report re-creates everything in `data/raw/` automatically, that folder can be excluded from version control with a `.gitignore` entry:

```
data/raw/
.Renviron
.Rhistory
.RData
*_files/
```

The smaller tract-level files in `data/processed/` can be committed so readers can inspect the results without rendering.

## Acknowledgments

Thanks to Dr. Joe Romano (BMIN), who helped focus the project on TCE and Superfund sites, and Colleen Morse (Penn Medicine BioBank), who advised on linking tract-level exposures to BioBank participants without sharing location data.
