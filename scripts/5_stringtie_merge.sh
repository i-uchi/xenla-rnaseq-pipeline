#!/bin/bash
# Environment: Local macOS (StringTie v1.3.4d)
# Prerequisite: Run after 4_stringtie_assemble.sh in the same directory

set -euo pipefail

GFF3="./0115R7_XENLA_9.2_Xenbase.gff3"
MERGELIST="./mergelist.txt"
THREADS=8

stringtie --merge -p ${THREADS} \
  -G "${GFF3}" \
  -o ./stringtie_merged.gtf \
  "${MERGELIST}"
