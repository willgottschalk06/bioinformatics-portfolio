#!/bin/bash
#SBATCH --job-name=countsJH
#SBATCH --time=02:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --output=featureCounts_%j.log
#SBATCH --error=featureCounts_%j.err
# Activate conda environment
module load anaconda3/2024.06
source activate /courses/BIOL2406.202710/shared/subread_env
# Generate counts from bam files
featureCounts -a Homo_sapiens.GRCh38.115.gtf \
              -p --countReadPairs \
              -s 0 \
              -t exon -g gene_id \
              -o counts.txt \
              -T "$SLURM_CPUS_PER_TASK" \
              aligned_output/*_Aligned.sortedByCoord.out.bam
