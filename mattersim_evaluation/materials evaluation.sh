#structure evaluation
export RESULTS_PATH="/home/hraza71/scratch/mattergen/results/test7/"

mattergen-evaluate \
  --structures_path=/home/hraza71/scratch/mattergen/results/test7/generated_crystals.extxyz \
  --relax=True \
  --structure_matcher='disordered' \
  --save_as="/home/hraza71/scratch/mattergen/results/test7/metrics.json" \
  --energy_correction_scheme="TRI2024"


  # relaxed structures in etxyz format 
  mattergen-evaluate \
  --structures_path=/home/hraza71/scratch/mattergen/results/test7/generated_crystals.extxyz \
  --relax=True \
  --structure_matcher='disordered' \
  --save_as=/home/hraza71/scratch/mattergen/results/test7/metrics_mattersim.json \
  --structures_output_path=/home/hraza71/scratch/mattergen/results/test7/relaxed_structures_mattersim.extxyz \
  --energy_correction_scheme="TRI2024"

  # detailed structures 
  mattergen-evaluate \
  --structures_path=/home/hraza71/scratch/mattergen/results/test7/generated_crystals.extxyz \
  --relax=True \
  --structure_matcher='disordered' \
  --save_as=/home/hraza71/scratch/mattergen/results/test7/metrics_detailed.json \
  --save_detailed_as=/home/hraza71/scratch/mattergen/results/test7/detailed_metrics_full.json \
  --structures_output_path=/home/hraza71/scratch/mattergen/results/test7/relaxed_structures_full.extxyz \
  --energy_correction_scheme="TRI2024"
