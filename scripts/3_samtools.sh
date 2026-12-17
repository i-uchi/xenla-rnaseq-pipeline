#!/bin/bash
#PBS -l ncpus=8
#PBS -l mem=48gb
#PBS -S /bin/bash
#PBS -J 1-18
# Environment: HPC cluster (PBS Pro, Samtools v1.11)
# Prerequisite: Run after 2_hisat2.sh in the same project root directory.

set -euo pipefail
cd "${PBS_O_WORKDIR}"

THREADS="${NCPUS:-8}"
OUT_DIR="./results"

samtools sort -@ "${THREADS}" -O BAM \
  "${OUT_DIR}/data_${PBS_ARRAY_INDEX}.sam" \
  -o "${OUT_DIR}/data_${PBS_ARRAY_INDEX}.bam"

samtools index "${OUT_DIR}/data_${PBS_ARRAY_INDEX}.bam"