# Screening of candidate AAV gene therapy trials following initial AACT data integration
# Screening rules developed using manually reviewed development sample
# Run from project root

library(tidyverse)
out <- "aav_outputs"
set.seed(5031)

# Load manually reviewed development sample and full set of candidate trials
dev <- read_csv(file.path(out,"cohort_validation_comparison.csv"), show_col_types=FALSE)
candidates <- read_csv(file.path(out,"cohort_review.csv"), col_types=cols(.default=col_character()))

# Regex function re-work for ease - case-insensitive pattern matching
rx <- function(x) regex(x, ignore_case=TRUE)

# Patterns indicating strong evidence of AAV involvement
# Account for variations in terminology, recombinant AAV prefixes, named serotypes/capsids and AAV-mediated gene therapy descriptions
strong <- rx(paste0(
 "\\badeno[-\\s]?associated\\s+vir(?:us(?:es)?|al)\\b",
 "|\\b(?:(?:sc|ss)[- ]?)?r?aav[- ]?(?:rh\\.?[0-9]+|hu\\.?[0-9]+|[0-9]{1,2}(?:[./][0-9]{1,2})?[a-z]?|php\\.[a-z0-9]+)",
 "|\\b(?:r|sc[- ]?r?|ss[- ]?r?)aav(?:[0-9]|[./-])",
 "|\\b(?:r|sc|ss)?aav\\s*[- ]?\\s*(?:based|mediated|derived|vector|capsid|gene therapy|gene transfer)",
 "|\\baav[- ](?:gad|mecp2)\\b"))

# AAV can also refer to ANCA-associated vasculitis rather than adeno-associated virus
vasc <- rx("anca[- ]associated vasculitis|granulomatosis with polyangiitis|microscopic polyangiitis")

# Flag intervention names suggesting no therapeutic vector is administered
# These records are sent to manual review rather than automatically excluded
nonadmin <- rx("^\\s*(?:no intervention|no treatment|dosage of aav neutralizing antibodies|blood sampling|blood collection)\\s*$")

# Screening function - combine relevant text fields and identify evidence of AAV use
# Intervention descriptions provide stronger evidence of actual vector administration than mentions of AAV in general study descriptions
screen <- function(x) {
 x %>% mutate(across(c(brief_title,official_title,intervention_names,intervention_descriptions,aliases,summary,detail,conditions),~replace_na(.x,"")),
 intervention_text=str_c(intervention_names,intervention_descriptions,aliases,sep=" | "),
 study_text=str_c(brief_title,official_title,summary,detail,sep=" | "),
 intervention_aav=str_detect(intervention_text,strong),
 study_aav=str_detect(study_text,strong),
 vasculitis_flag=str_detect(str_c(study_text,conditions,intervention_text),vasc),
 nonadministration_flag=str_detect(intervention_names,nonadmin),

 # Conservative screening rules:
 # Review - intervention name suggests no therapeutic vector administration
 # Yes - strong intervention-level evidence of AAV use without vasculitis flag
 # No - vasculitis-related record without strong evidence of AAV vector use
 # Review - all remaining ambiguous cases require manual assessment
 decision=case_when(nonadministration_flag~"review",
 intervention_aav & !vasculitis_flag~"yes",
 !intervention_aav & !study_aav & vasculitis_flag~"no",
 TRUE~"review"))
}

# Apply screening rules to full candidate cohort
screened <- screen(candidates)

# Compare screening decisions against manual development annotations
# Review is a referral for manual assessment, not a final inclusion/exclusion decision
print(count(screen(dev),include,decision))

# Summarize automatic inclusion, exclusion and manual review counts
print(count(screened,decision))
write_csv(screened,file.path(out,"cohort_screened.csv"))

# Review all unresolved cases!
# Initialize blank annotation fields for manual inclusion decisions and reasoning
queue <- screened %>% filter(decision=="review") %>% mutate(include=NA_character_,review_reason=NA_character_)

# Avoid overwriting existing manual review files
if(!file.exists(file.path(out,"cohort_review_queue.csv"))) write_csv(queue,file.path(out,"cohort_review_queue.csv"))

# Independent sample of automatic screening decisions - excludes development records
# Randomly sample up to 30 automatically included and 30 automatically excluded trials
# Remove screening decisions and diagnostic flags to reduce bias during manual review
audit <- screened %>% filter(decision!="review") %>% anti_join(dev,by="nct_id") %>% group_by(decision) %>% group_modify(~slice_sample(.x,n=min(30,nrow(.x)))) %>% ungroup() %>% mutate(include=NA_character_,review_reason=NA_character_) %>% select(-decision,-intervention_aav,-study_aav,-vasculitis_flag,-nonadministration_flag,-stratum,-any_of(c("aav_hit","strong_hit","intervention_hit","gene_hit","vasculitis_hit")))

# Preserve existing holdout sample and any completed annotations
if(!file.exists(file.path(out,"cohort_holdout.csv"))) write_csv(audit,file.path(out,"cohort_holdout.csv"))

# Example usage - from the project root directory:
# source("scripts/cohort_screening_v3.R")

# Inputs:
#   cohort_validation_comparison.csv - Manually reviewed development sample
#   cohort_review.csv                - Full set of candidate AAV trials

# Outputs:
#   cohort_screened.csv     - All candidates with screening decisions and diagnostic flags
#   cohort_review_queue.csv - Ambiguous trials requiring manual review
#   cohort_holdout.csv      - Independent sample of automatic screening decisions

# Screening holdout assesses agreement with manual annotations among automatically classified candidates, not sensitivity across all ClinicalTrials.gov records.
