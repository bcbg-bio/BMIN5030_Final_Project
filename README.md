# BMIN5030 Final Project

This repository contains templates for the final written report and GitHub repository. Follow the instructions below to clone this repository, and then turn in your final project's code via a pull request to this repository.

1.  To start, **fork** this BMIN503_Final_Project repository.
2.  **Clone** the forked repository to your computer.
3.  Modify the files provided, add your own, and **commit** changes to complete your final project.
4.  **Push**/sync the changes up to your GitHub account.
5.  Create a **pull request** on this, the original BMIN503_Final_Project, repository to turn in your final project.

**Overview**\
For the final project, I will be using the National Health Interview Survey (NHIS) data to conduct a cross-sectional study looking at traumatic brain injury (TBI) and chronic pain. I will use unsupervised machine learning to construct clustered phenotypes of chronic pain, and investigate the association between identified phenotypes and TBI. Since I will have multiple years of NHIS data, I will also explore trends in chronic pain and TBI over time.

**Introduction**\
Concussion and traumatic brain injury (TBI) is estimated to affect 3% of Americans annually, and approximately 19-29% of adults report life-time history of concussion or TBI [Waltzman et al, Daughterty et al]. Despite the vast majority of these injuries being classified as mild, a substantial proportion of individuals go on to experience persistent symptoms beyond the expected window of recovery. Chronic pain – including headache/migraine, neck and back pain, bodily, and widespread pain – is one of the most commonly reported sequelae [Papic et al, Grandhi et al]. Neurobiological evidence suggests that TBI may disrupt pain-modulating pathways through mechanisms such as neuroinflammation, glial activation, and central sensitization [Irvine et al, Khoury et al]. This study aims to investigate how certain types or patterns of chronic pain are associated with TBI, using data from the National Health Interview Survey (NHIS).

The association of TBI/concussion and chronic pain is an interdisciplinary problem related to neurology (subspecialities of trauma, headache/pain, cognitive impairment), rehabilitation sciences, and epidemiology. In addition, both TBI and chronic pain have been associated with neuropsychiatric and cognitive symptoms. One study found that individuals with TBI and chronic pain scored significantly worse on all psychological assessments [Cherup et al]. The association with psychiatric and cognitive function would also be helpful in identifying multifaceted phenotypes.

**Methods**\
Within the NHIS, not all years are asked the same questions. I have looked through the last 10 years of survey materials and found that the TBI related questions have only been asked in 2023, 2024, and 2025.

```{r}
nhis2023 <- read_csv('/Users/elainelo/Desktop/Y1/Fall 2026/BMIN5030 Data Science for BMI/Final Project/adult23csv/adult23.csv')
nhis2024 <- read_csv('/Users/elainelo/Desktop/Y1/Fall 2026/BMIN5030 Data Science for BMI/Final Project/adult24csv/adult24.csv')
nhis2025 <- read_csv('/Users/elainelo/Desktop/Y1/Fall 2026/BMIN5030 Data Science for BMI/Final Project/adult25csv/adult25.csv')
```

For data cleaning, I will need to identify the variables to merge, ensure they are in the same class, then merge. As a part of exploratory data analysis, I will need to understand distribution patterns of relevant variables as well as missingness. 

For the analysis, I plan to create:\
- Table 1 of all relevant variables\
- Histograms of important variables; scatterplots against TBI\
- Clusters of chronic pain phenotypes, potentially include psychiatric/cognitive symptoms based on data availability\
- Associations with TBI\
- Trends over time\
- Sensitivity analyses of different ways to define TBI in the dataset\

**Citations**\
Waltzman, Dana, Lindsey I. Black, Jill Daugherty, Alexis B. Peterson, and Benjamin Zablotsky. “Prevalence of Traumatic Brain Injury among Adults and Children.” Annals of Epidemiology 103 (March 2025): 40–47. https://doi.org/10.1016/j.annepidem.2025.02.005.\
Daugherty, Jill, Alexis Peterson, Lindsey Black, and Dana Waltzman. “Summary of the Centers for Disease Control and Prevention’s Self-Reported Traumatic Brain Injury Survey Efforts.” Journal of Head Trauma Rehabilitation 40, no. 1 (2025): E1–12. https://doi.org/10.1097/HTR.0000000000000975.\
Papic, Christopher, Josephine Wyborn, Regina Schultz, Annette Kifley, Ian D. Cameron, and Grahame Simpson. “Prevalence, Predictors, and Treatment of Chronic Pain after Complicated Mild to Severe Traumatic Brain Injury: A Systematic Review and Meta-Analysis.” Pain 167, no. 3 (2026): 528–50. https://doi.org/10.1097/j.pain.0000000000003831.\
Grandhi, Ramesh, Samon Tavakoli, Catherine Ortega, and Maureen Simmonds. “A Review of Chronic Pain and Cognitive, Mood, and Motor Dysfunction Following Mild Traumatic Brain Injury: Complex, Comorbid, and/or Overlapping Conditions?” Brain Sciences 7, no. 12 (2017): 160. https://doi.org/10.3390/brainsci7120160.\
Irvine, Karen-Amanda, and J. David Clark. “Chronic Pain After Traumatic Brain Injury: Pathophysiology and Pain Mechanisms.” Pain Medicine 19, no. 7 (2018): 1315–33. https://doi.org/10.1093/pm/pnx153.\
Khoury, Samar, Julia Segal, Marc Parisien, et al. “Post-Concussion Symptoms and Chronic Pain after Mild Traumatic Brain Injury Are Modulated by Multiple Locus Effect in the BDNF Gene through the Expression of Antisense: A Pilot Prospective Control Study.” Canadian Journal of Pain 1, no. 1 (2017): 112–26. https://doi.org/10.1080/24740527.2017.1362942.\
Cherup, Nicholas P., Linda E. Robayo, Roberta Vastano, Loriann Fleming, Bonnie E. Levin, and Eva Widerström-Noga. “Neuropsychological Function in Traumatic Brain Injury and the Influence of Chronic Pain.” Perceptual and Motor Skills 130, no. 4 (2023): 1495–523. https://doi.org/10.1177/00315125231174082.\


Follow the instructions [here](https://guides.github.com/activities/forking/) if you are unsure what the above steps mean.

DUE DATE FOR FINAL VERSION: 12/18/25 11:59PM EST. This is a hard deadline. Turn in whatever you have by this date.

<!-- Links -->
