#!/bin/bash
#PBS -l ncpus=8
#PBS -l mem=48gb
#PBS -S /bin/bash
# Environment: HPC cluster (PBS Pro, HISAT2 v2.2.0)
# Prerequisite: Run in the project root directory containing XL9_2.fa.

source /etc/profile.d/modules.sh
module load hisat2

set -euo pipefail
cd "${PBS_O_WORKDIR}"

REF_FA="./XL9_2.fa"
INDEX_PREFIX="./XL9_2"

hisat2-build "${REF_FA}" "${INDEX_PREFIX}"