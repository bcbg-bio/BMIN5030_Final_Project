library(tidyverse)

rx <- function(x) regex(x, ignore_case=TRUE)
ns <- 'Not stated'

# Normalization function
normalize <- function(x) {
 x <- str_replace_all(x, fixed('~'), '\n')
 x <- str_replace_all(x, fixed('\\'), '')
 str_replace_all(x, c('；'=';', '：'=':', '＞'='>', '＜'='<'))
}

# Formatting
segment <- function(x) {
 lines <- str_split(str_replace_all(normalize(x), rx('(?<!^)(?<!\\n)(?=\\b(?:inclusion|exclusion) criteria\\b)'), '\n'), '\n')[[1]]
 section <- 'unknown'; out <- list(); current <- ''; sec <- section
 flush <- function() if(nzchar(str_trim(current))) tibble(section=sec, clause=str_squish(current)) else NULL
 for(line in lines) {
  line <- str_trim(line)
  if(str_detect(line,rx('(?:inclusion|exclusion) criteria\\s*:?\\s*$|^(?:inclusion|exclusion) criteria\\s*:'))) {
   out <- append(out,list(flush())); current <- ''; section <- if(str_detect(line,rx('exclusion criteria'))) 'exclusion' else 'inclusion'; sec <- section
   line <- str_trim(str_replace(line,rx('^.*?(?:inclusion|exclusion) criteria\\s*:?'),''))
  }
  if(!nzchar(line)) next
  if(str_detect(line,'^(?:[-*•]|[0-9]+[.)])\\s*')) {out <- append(out,list(flush())); current <- line; sec <- section} else {current <- paste(current,line)}
 }
 bind_rows(c(out,list(flush())))
}

# List of patterns for regex to catch
anchor <- rx('\\b(?:r|sc[- ]?r?)?aav(?:[- ]?(?:rh\\.?[0-9]+|[0-9]+|s3|lk03))?\\b|adeno[- ]associated vir(?:us|al)|\\bcapsid\\b')
ab <- rx('antibod|\\bnabs?\\b|\\btabs?\\b|seroposit|seronegat|tit(?:er|re)s?')
sero <- rx('\\b(?:r|sc[- ]?r?)?aav[- ]?(?:rh\\.?[0-9]+|[0-9]{1,2}|s3|lk03)\\b')
threshold <- rx('(?:(?:[<>≤≥]=?|greater than|less than|above|below|at least|at most)\\s*)?1\\s*[:/]\\s*[0-9]+(?:,[0-9]{3})*(?:\\.[0-9]+)?|(?:[<>≤≥]=?|greater than|less than|above|below)\\s*[0-9]+(?:\\.[0-9]+)?\\s*(?:%|(?:m?iu|u|ng|ug|µg)/ml)')
negative <- rx('negative|absence|\\bno\\b|low|below|less than|at most|[<≤]')
positive <- rx('positive|presence|detectable|high|above|greater than|[>≥]|antibod|tit(?:er|re)')
nonrule <- rx('regardless of|irrespective of|not (?:an? )?(?:exclusion|required)|will be (?:measured|monitored)')
assay_patterns <- c(ELISA='\\belisa\\b|enzyme[- ]linked immunosorbent assay',ECLIA='\\beclia\\b|electrochemiluminescen',Luminex='\\bluminex\\b',`Neutralization assay`='neutraliz\\w* assay|neutralis\\w* assay|transduction inhibition assay',`Binding assay`='binding (?:antibody )?assay')

canonical_serotype <- function(x) {
 x <- str_to_upper(str_remove_all(str_remove(x,rx('^(?:sc[- ]?)?r(?=aav)')),'[- .]'))
 x <- str_replace(x, '^AAVRH', 'AAVrh')
 str_replace(x, '^AAVLK03$', 'AAV-LK03')
}

collapse <- function(x) {x <- unique(x[!is.na(x)&nzchar(x)]); if(length(x)) paste(x,collapse='; ') else ns}
extract <- function(d) {
 audit <- d %>% filter(!is.na(criteria),str_trim(criteria)!='') %>% transmute(nct_id,parts=map(criteria,segment)) %>% unnest(parts) %>% mutate(relevant=str_detect(clause,anchor)&str_detect(clause,ab), restriction=relevant & !str_detect(clause,nonrule) & ((section=='exclusion' & str_detect(clause,positive) & !str_detect(clause,rx('^(?:[-*•]|[0-9]+[.)])?\\s*(?:absence|no|negative)\\b'))) | (section=='inclusion' & str_detect(clause,negative)) | (section=='unknown' & str_detect(clause,rx('\\b(?:must|shall|required to|eligible only if)\\b')) & str_detect(clause,negative))), serotypes=map_chr(str_extract_all(clause,sero),~collapse(canonical_serotype(.x))),thresholds=map_chr(str_extract_all(clause,threshold),collapse),assays=map_chr(clause,~collapse(names(assay_patterns)[map_lgl(assay_patterns,function(p)str_detect(.x,rx(p)))])))
 pred <- audit %>% filter(restriction) %>% group_by(nct_id) %>% summarise(restriction='Yes',across(c(serotypes,thresholds,assays),~collapse(.x[.x!=ns])),evidence=paste(clause,collapse=' | '),.groups='drop')
 list(audit=audit,pred=d %>% select(nct_id,criteria) %>% left_join(pred,by='nct_id') %>% mutate(across(c(restriction,serotypes,thresholds,assays),~if_else(is.na(criteria)|str_trim(criteria)=='',NA_character_,coalesce(.x,ns)))) %>% select(-criteria))
}
