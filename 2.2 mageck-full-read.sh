#mageck-full-read
mkdir -p data/FASTQ_sgRNA_Count/full
PYTHONPATH=/tmp/mageck-original/liulab-mageck-c491c3874dca .venv/bin/python /tmp/mageck-original/liulab-mageck-c491c3874dca/bin/mageck count \
  -l data/raw/broadgpp-brunello-library-corrected.txt \
  -n data/FASTQ_sgRNA_Count/full/NMD_screen \
  --sample-label PTC231_sorted_rep1,PTC231_sorted_rep2,PTC35_sorted_rep1,PTC35_sorted_rep2,PTC231_unsorted_rep1,PTC231_unsorted_rep2,PTC35_unsorted_rep1,PTC35_unsorted_rep2 \
  --fastq data/raw/SRR10959079.fastq.gz data/raw/SRR10959080.fastq.gz data/raw/SRR10959081.fastq.gz data/raw/SRR10959082.fastq.gz data/raw/SRR10959083.fastq.gz data/raw/SRR10959084.fastq.gz data/raw/SRR10959085.fastq.gz data/raw/SRR10959086.fastq.gz \
  --trim-5 17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
