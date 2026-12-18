# Regex-based extraction of anti-AAV antibody eligibility restrictions
# Rules developed using 50-trial development sample and frozen prior to holdout evaluation
# No changes to extraction rules following independent holdout evaluation
# Selected for full-cohort analysis based on held-out performance, interpretability and computational efficiency

library(tidyverse)

# Regex function re-work for ease - case-insensitive pattern matching
rx <- function(x) regex(x, ignore_case=TRUE)

# Default label for information not explicitly identified in eligibility text
ns <- 'Not stated'

# Normalization function - restore line breaks and standardize punctuation
# Accounting for formatting and escaped characters in original AACT eligibility text
normalize <- function(x) {
 x <- str_replace_all(x, fixed('~'), '\n')
 x <- str_replace_all(x, fixed('\\'), '')
 str_replace_all(x, c('；'=';', '：'=':', '＞'='>', '＜'='<'))
}

# Segment eligibility criteria into individual clauses while preserving section context
# Antibody restrictions can appear in either inclusion or exclusion criteria
# Criteria without an identifiable section heading are labeled 'unknown'
segment <- function(x) {
 lines <- str_split(str_replace_all(normalize(x), rx('(?<!^)(?<!\\n)(?=\\b(?:inclusion|exclusion) criteria\\b)'), '\n'), '\n')[[1]]
 section <- 'unknown'; out <- list(); current <- ''; sec <- section

 # Save accumulated clause and its corresponding eligibility section
 flush <- function() if(nzchar(str_trim(current))) tibble(section=sec, clause=str_squish(current)) else NULL

 for(line in lines) {
  line <- str_trim(line)

  # Identify inclusion/exclusion headings and update section label
  # Save previous clause before transitioning to a new section
  if(str_detect(line,rx('(?:inclusion|exclusion) criteria\\s*:?\\s*$|^(?:inclusion|exclusion) criteria\\s*:'))) {
   out <- append(out,list(flush())); current <- ''; section <- if(str_detect(line,rx('exclusion criteria'))) 'exclusion' else 'inclusion'; sec <- section
   line <- str_trim(str_replace(line,rx('^.*?(?:inclusion|exclusion) criteria\\s*:?'),''))
  }

  if(!nzchar(line)) next

  # Bullets and numbered items indicate the start of a new clause
  # Otherwise, append text to current clause to preserve wrapped eligibility statements
  if(str_detect(line,'^(?:[-*•]|[0-9]+[.)])\\s*')) {out <- append(out,list(flush())); current <- line; sec <- section} else {current <- paste(current,line)}
 }

 # Combine segmented clauses into a single table
 bind_rows(c(out,list(flush())))
}

# List of patterns for regex to catch!
# AAV/vector/capsid terminology used to establish relevance to gene therapy
anchor <- rx('\\b(?:r|sc[- ]?r?)?aav(?:[- ]?(?:rh\\.?[0-9]+|[0-9]+|s3|lk03))?\\b|adeno[- ]associated vir(?:us|al)|\\bcapsid\\b')

# Antibody-related terminology, including common abbreviations and titer references
ab <- rx('antibod|\\bnabs?\\b|\\btabs?\\b|seroposit|seronegat|tit(?:er|re)s?')

# Explicitly named AAV serotypes/capsids - generic AAV mentions do not count
sero <- rx('\\b(?:r|sc[- ]?r?)?aav[- ]?(?:rh\\.?[0-9]+|[0-9]{1,2}|s3|lk03)\\b')

# Numeric antibody thresholds, retaining comparators when explicitly provided
# Account for dilution ratios, percentages and concentration-based cutoffs
threshold <- rx('(?:(?:[<>≤≥]=?|greater than|less than|above|below|at least|at most)\\s*)?1\\s*[:/]\\s*[0-9]+(?:,[0-9]{3})*(?:\\.[0-9]+)?|(?:[<>≤≥]=?|greater than|less than|above|below)\\s*[0-9]+(?:\\.[0-9]+)?\\s*(?:%|(?:m?iu|u|ng|ug|µg)/ml)')

# Direction of antibody-related eligibility requirement
# Negative/low antibody status may be required for inclusion
# Positive/high antibody status may be grounds for exclusion
negative <- rx('negative|absence|\\bno\\b|low|below|less than|at most|[<≤]')
positive <- rx('positive|presence|detectable|high|above|greater than|[>≥]|antibod|tit(?:er|re)')

# Identify antibody mentions that do not necessarily represent eligibility restrictions
# E.g., antibody monitoring or statements that eligibility is independent of antibody status
nonrule <- rx('regardless of|irrespective of|not (?:an? )?(?:exclusion|required)|will be (?:measured|monitored)')

# Explicitly named assay methodologies
# Antibody types (e.g., NAb, total binding antibody) alone do not constitute assay methods
assay_patterns <- c(ELISA='\\belisa\\b|enzyme[- ]linked immunosorbent assay',ECLIA='\\beclia\\b|electrochemiluminescen',Luminex='\\bluminex\\b',`Neutralization assay`='neutraliz\\w* assay|neutralis\\w* assay|transduction inhibition assay',`Binding assay`='binding (?:antibody )?assay')

# Standardize serotype formatting to facilitate comparison across trials
# Remove recombinant prefixes and formatting differences (e.g., rAAV8 -> AAV8)
# Preserve conventional capitalization of AAVrh and formatting of AAV-LK03
canonical_serotype <- function(x) {
 x <- str_to_upper(str_remove_all(str_remove(x,rx('^(?:sc[- ]?)?r(?=aav)')),'[- .]'))
 x <- str_replace(x, '^AAVRH', 'AAVrh')
 str_replace(x, '^AAVLK03$', 'AAV-LK03')
}

# Combine unique extracted values into semicolon-separated strings
# Return 'Not stated' when no information is extracted
collapse <- function(x) {x <- unique(x[!is.na(x)&nzchar(x)]); if(length(x)) paste(x,collapse='; ') else ns}

# Main extraction function - takes trial-level dataset containing nct_id and criteria
# Returns both clause-level audit table and trial-level predictions
extract <- function(d) {

 # Segment non-empty eligibility criteria and retain NCT identifiers
 # Clause is relevant if both AAV/capsid and antibody-related terminology are present
 audit <- d %>%
  filter(!is.na(criteria),str_trim(criteria)!='') %>%
  transmute(nct_id,parts=map(criteria,segment)) %>%
  unnest(parts) %>%
  mutate(
   relevant=str_detect(clause,anchor)&str_detect(clause,ab),

   # Identify restrictions based on eligibility section and direction of requirement
   # Exclusion - positive/high antibody status or other matching antibody terminology
   # Inclusion - negative/low antibody status required
   # Unknown - explicit requirement for negative/low antibody status
   # Exclude clauses matching non-restriction patterns
   restriction=relevant & !str_detect(clause,nonrule) & (
    (section=='exclusion' & str_detect(clause,positive) & !str_detect(clause,rx('^(?:[-*•]|[0-9]+[.)])?\\s*(?:absence|no|negative)\\b'))) |
    (section=='inclusion' & str_detect(clause,negative)) |
    (section=='unknown' & str_detect(clause,rx('\\b(?:must|shall|required to|eligible only if)\\b')) & str_detect(clause,negative))
   ),

   # Extract secondary fields independently at clause level
   # Retain all clauses for auditing, but only restriction-positive clauses contribute extracted information to final trial-level predictions
   serotypes=map_chr(str_extract_all(clause,sero),~collapse(canonical_serotype(.x))),
   thresholds=map_chr(str_extract_all(clause,threshold),collapse),
   assays=map_chr(clause,~collapse(names(assay_patterns)[map_lgl(assay_patterns,function(p)str_detect(.x,rx(p)))]))
  )

 # Aggregate restriction-positive clauses at trial level
 # Positive if at least one qualifying antibody restriction is detected
 # Combine extracted vals and retain supporting clauses for manual verification
 pred <- audit %>%
  filter(restriction) %>%
  group_by(nct_id) %>%
  summarise(
   restriction='Yes',
   across(c(serotypes,thresholds,assays),~collapse(.x[.x!=ns])),
   evidence=paste(clause,collapse=' | '),
   .groups='drop'
  )

 # Return all original trials, including those without detected restrictions
 # 'Not stated' indicates no information was identified by the extraction rules
 # Missing/empty eligibility criteria remain NA rather than being treated as negative
 list(audit=audit,pred=d %>% select(nct_id,criteria) %>% left_join(pred,by='nct_id') %>% mutate(across(c(restriction,serotypes,thresholds,assays),~if_else(is.na(criteria)|str_trim(criteria)=='',NA_character_,coalesce(.x,ns)))) %>% select(-criteria))
}


# Example usage - from the project root directory:
# source("scripts/antibody_regex_frozen.R")

# Independent holdout evaluation:
# holdout <- read_csv("aav_outputs/antibody_holdout.csv",show_col_types=FALSE)
# holdout_regex <- extract(holdout)
# write_csv(holdout_regex$pred,"aav_outputs/antibody_holdout_regex.csv")

# Full-cohort extraction:
# final_cohort <- read_csv("aav_outputs/final_aav_cohort.csv",show_col_types=FALSE)
# full_regex <- extract(final_cohort)
# write_csv(full_regex$pred,"aav_outputs/antibody_full_cohort_predictions.csv")
# write_csv(full_regex$audit,"aav_outputs/antibody_full_cohort_clause_audit.csv")

# Outputs:
#   $pred  - Trial-level predictions for restriction, serotypes, thresholds, assays and supporting evidence
#   $audit - Clause-level diagnostic table containing eligibility section, relevance/restriction flags and extracted secondary fields

# 'Not stated' should not be interpreted as confirmation that a trial has no antibody screening requirements. Predictions reflect information detected in publicly documented eligibility criteria.
