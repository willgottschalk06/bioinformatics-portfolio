#!/bin/bash
#SBATCH -J fastqc_multiqc
#SBATCH -N 1
#SBATCH -c 4
#SBATCH --mem=16G
#SBATCH -t 04:00:00
#SBATCH -o fastqc_%j.out
#SBATCH -e fastqc_%j.err
# Stop job from running after error
set -euo pipefail
# Clear previously loaded modules
module purge
# Load modules for script
module load fastqc/0.12.1 anaconda3/2024.06
# Activate conda env for multiqc
source activate /courses/BIOL2406.202710/shared/multiqc_env
# Create a dir for the fastqc reports
mkdir -p fastqc_reports
# Run fastqc, 4 files at a time
fastqc -t 4 -o fastqc_reports fastq_files/*.fastq
# Run multiqc on the fastqc_reports
multiqc fastqc_reports -o multiqc_report
