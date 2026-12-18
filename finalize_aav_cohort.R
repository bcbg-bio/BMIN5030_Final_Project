library(tidyverse)

# Running all of this from the project root - place all input CSVs in aav_outputs!
root <- 'aav_outputs'
read <- function(name) read_csv(file.path(root,name),show_col_types=FALSE,col_types=cols(.default=col_character()))
s <- read('cohort_screened.csv')
q <- read('cohort_review_prioritized.csv')
a <- read('recall_audit.csv')
dev <- read('antibody_development.csv')

# Duplication check
stopifnot(!anyDuplicated(s$nct_id), !anyDuplicated(q$nct_id), !anyDuplicated(a$nct_id),setequal(q$nct_id,s$nct_id[s$decision=='review']),!any(a$nct_id %in% s$nct_id))

check <- function(x) {
 x$include <- str_to_lower(str_trim(x$include))
 if(any(!x$include %in% c('yes','no','uncertain'))) stop('Complete all inclusion labels: Yes, No, or Uncertain.')
 if(any(is.na(x$review_reason)|!nzchar(str_trim(x$review_reason)))) stop('Record a reason for each review decision.')
 x
}

q <- check(q); a <- check(a)
cohort <- bind_rows(s %>% filter(decision=='yes') %>% mutate(cohort_source='automatic'),s %>% filter(nct_id %in% q$nct_id[q$include=='yes']) %>% mutate(cohort_source='manual'),a %>% filter(include=='yes') %>% mutate(cohort_source='recall audit'))
stopifnot(!anyDuplicated(cohort$nct_id))
write_csv(cohort,file.path(root,'final_aav_cohort.csv'))
write_csv(bind_rows(q %>% filter(include=='uncertain'),a %>% filter(include=='uncertain')),file.path(root,'unresolved_cohort.csv'))
print(count(cohort,cohort_source)); print(count(q,include)); print(count(a,include))
if(any(a$include=='yes')) warning('Recall audit found missed trials; investigate their shared features and rescreen before claiming a comprehensive cohort.')
if(any(c(q$include,a$include)=='uncertain')) warning('Uncertain records excluded from primary cohort; report counts and assess sensitivity.')

# Random holdout from final cohort 
pool <- cohort %>% filter(!nct_id %in% dev$nct_id,!is.na(criteria),str_trim(criteria)!='') %>% arrange(nct_id)
stopifnot(nrow(pool)>=50)
set.seed(5031)
test <- slice_sample(pool,n=50) %>% select(nct_id,brief_title,intervention_names,criteria)
path <- file.path(root,'antibody_holdout.csv')

# Stop for overwriting
if(file.exists(path)) stop('Holdout already exists; do not redraw or overwrite it.')
write_csv(test,path)
write_csv(test %>% mutate(restriction=NA_character_,serotypes=NA_character_,thresholds=NA_character_,assays=NA_character_,evidence=NA_character_,annotation_notes=NA_character_),file.path(root,'antibody_holdout_manual_review.csv'))
