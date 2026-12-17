#!/bin/bash
#PBS -l ncpus=8
#PBS -l mem=48gb
#PBS -S /bin/bash
#PBS -J 1-18
# Environment: HPC cluster (PBS Pro, HISAT2 v2.2.0)
# Prerequisite: Run after 1_hisat2-build.sh in the project root directory
#               containing XL9_2.*.ht2 and ./data/data_1_L*.fastq.gz - data_18_L*.fastq.gz.

source /etc/profile.d/modules.sh
module load hisat2

set -euo pipefail
cd "${PBS_O_WORKDIR}"

THREADS="${NCPUS:-8}"
INDEX_PREFIX="./XL9_2"
DATA_DIR="./data"
OUT_DIR="./results"

mkdir -p "${OUT_DIR}"

INFILE=$(echo "${DATA_DIR}/data_${PBS_ARRAY_INDEX}_L"*.fastq.gz | sed 's/ /,/g')

hisat2 -p "${THREADS}" --dta \
  -x "${INDEX_PREFIX}" \
  -U "${INFILE}" \
  -S "${OUT_DIR}/data_${PBS_ARRAY_INDEX}.sam"