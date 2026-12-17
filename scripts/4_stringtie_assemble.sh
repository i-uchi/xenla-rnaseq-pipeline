#!/bin/bash
# Environment: Local macOS (StringTie v1.3.4d)
# Prerequisite: Run in the directory containing data_1.bam - data_18.bam
#               and 0111R7_XENLA_9.2_Xenbase.gff3.

set -euo pipefail

GFF3="./0115R7_XENLA_9.2_Xenbase.gff3"
THREADS=8

stringtie -p ${THREADS} -G "${GFF3}" -o ./data_1.gtf -l data_1 ./data_1.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_2.gtf -l data_2 ./data_2.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_3.gtf -l data_3 ./data_3.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_4.gtf -l data_4 ./data_4.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_5.gtf -l data_5 ./data_5.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_6.gtf -l data_6 ./data_6.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_7.gtf -l data_7 ./data_7.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_8.gtf -l data_8 ./data_8.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_9.gtf -l data_9 ./data_9.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_10.gtf -l data_10 ./data_10.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_11.gtf -l data_11 ./data_11.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_12.gtf -l data_12 ./data_12.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_13.gtf -l data_13 ./data_13.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_14.gtf -l data_14 ./data_14.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_15.gtf -l data_15 ./data_15.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_16.gtf -l data_16 ./data_16.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_17.gtf -l data_17 ./data_17.bam
stringtie -p ${THREADS} -G "${GFF3}" -o ./data_18.gtf -l data_18 ./data_18.bam
