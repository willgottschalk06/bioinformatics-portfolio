#!/bin/bash
#SBATCH -J sra_download
#SBATCH -N 1
#SBATCH --cpus-per-task=4
#SBATCH -t 12:00:00
#SBATCH --mem=16G
#SBATCH -o sra_%j.out
#SBATCH -e sra_%j.err


# Load SRA Toolkit if your cluster uses modules (adjust name/version)
# module load sra-toolkit
module load sratoolkit/12Dec2024

set -euo pipefail

mkdir -p sra_files fastq_files

# Step 1: download .sra files
prefetch --option-file SRR_ACC_List.txt --output-directory sra_files

# Step 2: convert each to FASTQ
for f in sra_files/SRR*/SRR*.sra; do
    echo "Processing $f"
    fasterq-dump --split-3 --threads 4 \
        --outdir fastq_files \
        --temp "${TMPDIR:-/tmp}" \
        "$f"
done
