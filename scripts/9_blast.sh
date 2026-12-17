#!/bin/sh
#PBS -l ncpus=16

source /apl/bio/etc/bio.sh
module load blast+
module load gffread

cd ${PBS_O_WORKDIR}

OPT='qseqid sseqid pident length mismatch gapopen qstart qend sstart send evalue bitscore staxids sscinames stitle'

gffread -E stringtie_merged.gtf -g XL9_2.fa.gz -w exons.fa

blastx -db nr -query exons.fa -out blastout.tab -outfmt "6 ${OPT}" -evalue 0.001 -num_threads 16
blastx -db nr -query exons.fa -out blastout.xml -outfmt 5 -evalue 0.001 -num_threads 16

