#!/bin/bash
#SBATCH -J starindex
#SBATCH -N 1
#SBATCH -n 1
#SBATCH --cpus-per-task=16
#SBATCH --mem=48G
#SBATCH -o output_%j.txt
#SBATCH -e error_%j.txt
#SBATCH -t 04:00:00

# Activate the STAR conda environment (two steps!)
module load anaconda3/2024.06
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate /courses/BIOL2406.202710/shared/star_env
# Output directory for the index
mkdir -p star_index

STAR --runMode genomeGenerate \
     --runThreadN $SLURM_CPUS_PER_TASK \
     --genomeDir star_index \
     --genomeFastaFiles Homo_sapiens.GRCh38.dna_sm.primary_assembly.fa \
     --sjdbGTFfile Homo_sapiens.GRCh38.115.gtf \
     --sjdbOverhang 100
