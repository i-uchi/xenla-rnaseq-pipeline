#!/bin/bash
# Environment: Local macOS (prepDE.py from StringTie)
# Prerequisite: Run after 6_stringtie_quant.sh in the same directory.
# Note: prepDE.py is obtained from the official StringTie distribution.

set -euo pipefail

prepDE.py -i ./ballgown