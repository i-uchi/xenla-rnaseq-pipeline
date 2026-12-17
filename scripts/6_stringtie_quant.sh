#!/bin/bash
# Environment: Local macOS (StringTie v1.3.4d)
# Prerequisite: Run after 5_stringtie_merge.sh in the same directory.

set -euo pipefail

MERGED_GTF="./stringtie_merged.gtf"
THREADS=8

mkdir -p ./ballgown

stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_1/data_1.gtf ./data_1.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_2/data_2.gtf ./data_2.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_3/data_3.gtf ./data_3.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_4/data_4.gtf ./data_4.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_5/data_5.gtf ./data_5.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_6/data_6.gtf ./data_6.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_7/data_7.gtf ./data_7.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_8/data_8.gtf ./data_8.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_9/data_9.gtf ./data_9.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_10/data_10.gtf ./data_10.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_11/data_11.gtf ./data_11.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_12/data_12.gtf ./data_12.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_13/data_13.gtf ./data_13.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_14/data_14.gtf ./data_14.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_15/data_15.gtf ./data_15.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_16/data_16.gtf ./data_16.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_17/data_17.gtf ./data_17.bam
stringtie -e -B -p ${THREADS} -G "${MERGED_GTF}" -o ./ballgown/data_18/data_18.gtf ./data_18.bam