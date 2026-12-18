library(tidyverse)
out <- "aav_outputs"
set.seed(5031)

dev <- read_csv(file.path(out,"cohort_validation_comparison.csv"), show_col_types=FALSE)
candidates <- read_csv(file.path(out,"cohort_review.csv"), col_types=cols(.default=col_character()))

# Regex function re-name for ease
rx <- function(x) regex(x, ignore_case=TRUE)

# First pass at screening
strong <- rx(paste0(
 "\\badeno[-\\s]?associated\\s+vir(?:us(?:es)?|al)\\b",
 "|\\b(?:(?:sc|ss)[- ]?)?r?aav[- ]?(?:rh\\.?[0-9]+|hu\\.?[0-9]+|[0-9]{1,2}(?:[./][0-9]{1,2})?[a-z]?|php\\.[a-z0-9]+)",
 "|\\b(?:r|sc[- ]?r?|ss[- ]?r?)aav(?:[0-9]|[./-])",
 "|\\b(?:r|sc|ss)?aav\\s*[- ]?\\s*(?:based|mediated|derived|vector|capsid|gene therapy|gene transfer)",
 "|\\baav[- ](?:gad|mecp2)\\b"))
vasc <- rx("anca[- ]associated vasculitis|granulomatosis with polyangiitis|microscopic polyangiitis")

# Flag - Intervention names indicating no administered vector
nonadmin <- rx("^\\s*(?:no intervention|no treatment|dosage of aav neutralizing antibodies|blood sampling|blood collection)\\s*$")
screen <- function(x) {
 x %>% mutate(across(c(brief_title,official_title,intervention_names,intervention_descriptions,aliases,summary,detail,conditions),~replace_na(.x,"")),
 intervention_text=str_c(intervention_names,intervention_descriptions,aliases,sep=" | "),
 study_text=str_c(brief_title,official_title,summary,detail,sep=" | "),
 intervention_aav=str_detect(intervention_text,strong),
 study_aav=str_detect(study_text,strong),
 vasculitis_flag=str_detect(str_c(study_text,conditions,intervention_text),vasc),
 nonadministration_flag=str_detect(intervention_names,nonadmin),
 decision=case_when(nonadministration_flag~"review",
 intervention_aav & !vasculitis_flag~"yes",
 !intervention_aav & !study_aav & vasculitis_flag~"no",
 TRUE~"review"))
}
screened <- screen(candidates)
print(count(screen(dev),include,decision))
print(count(screened,decision))
write_csv(screened,file.path(out,"cohort_screened.csv"))

# Review all unresolved cases!
queue <- screened %>% filter(decision=="review") %>% mutate(include=NA_character_,review_reason=NA_character_)
if(!file.exists(file.path(out,"cohort_review_queue.csv"))) write_csv(queue,file.path(out,"cohort_review_queue.csv"))

# Independent sample of automatic decisions - this excludes development records
audit <- screened %>% filter(decision!="review") %>% anti_join(dev,by="nct_id") %>% group_by(decision) %>% group_modify(~slice_sample(.x,n=min(30,nrow(.x)))) %>% ungroup() %>% mutate(include=NA_character_,review_reason=NA_character_) %>% select(-decision,-intervention_aav,-study_aav,-vasculitis_flag,-nonadministration_flag,-stratum,-any_of(c("aav_hit","strong_hit","intervention_hit","gene_hit","vasculitis_hit")))
if(!file.exists(file.path(out,"cohort_holdout.csv"))) write_csv(audit,file.path(out,"cohort_holdout.csv"))
