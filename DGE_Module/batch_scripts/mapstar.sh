#!/bin/bash
#SBATCH -J alignJH
#SBATCH -N 1
#SBATCH -n 1
#SBATCH --cpus-per-task=16
#SBATCH --mem=32G
#SBATCH --time=12:00:00
#SBATCH -o output_%j.txt
#SBATCH -e error_%j.txt

set -euo pipefail

module purge
module load anaconda3/2024.06
eval "$(conda shell.bash hook)"
conda activate /courses/BIOL2406.202710/shared/star_env

GENOME_DIR="star_index"
FASTQ_DIR="fastq_files"

mkdir -p aligned_output

RUNS=(
  SRR1039508
  SRR1039509
  SRR1039510
  SRR1039512
  SRR1039513
  SRR1039514
  SRR1039516
  SRR1039517
  SRR1039518
  SRR1039520
  SRR1039521
  SRR1039522
)

for run in "${RUNS[@]}"; do
  R1="${FASTQ_DIR}/${run}_1.fastq"
  R2="${FASTQ_DIR}/${run}_2.fastq"

  if [[ ! -f "$R1" || ! -f "$R2" ]]; then
    echo "ERROR: missing paired files for ${run}" >&2
    exit 1
  fi

  echo "Aligning ${run}"
  STAR --genomeDir "$GENOME_DIR" \
       --readFilesIn "$R1" "$R2" \
       --runThreadN "$SLURM_CPUS_PER_TASK" \
       --outFileNamePrefix "aligned_output/${run}_" \
	--outSAMtype BAM SortedByCoordinate \
       --quantMode GeneCounts \
       --limitBAMsortRAM 20000000000
done

echo "All alignments finished"
