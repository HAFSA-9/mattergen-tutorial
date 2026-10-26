#!/bin/bash
# Evaluate MatterGen-generated crystal structures

export RESULTS_PATH="/home/hraza71/..../"

# Basic evaluation by adding the energy correction scheme TRI2024
mattergen-evaluate \
  --structures_path=$RESULTS_PATH/generated_crystals.extxyz \
  --relax=True \
  --structure_matcher='disordered' \
  --save_as=$RESULTS_PATH/metrics.json \
  --energy_correction_scheme="TRI2024"

#If you want to save the relaxed structures, together with their energies, forces, and stresses, add --structures_output_path=YOUR_PATH to the script call, like so:
mattergen-evaluate \
  --structures_path=$RESULTS_PATH/generated_crystals.extxyz \
  --relax=True \
  --structure_matcher='disordered' \
  --save_as=$RESULTS_PATH/metrics_mattersim.json \
  --structures_output_path=$RESULTS_PATH/relaxed_structures_mattersim.extxyz \
  --energy_correction_scheme="TRI2024"

# If you want to obtain per-structure metrics (e.g., energy_above_hull for every crystal rather than just the average), 
# add --save_detailed_as to save a JSON file with per-structure values:
mattergen-evaluate \
  --structures_path=$RESULTS_PATH/generated_crystals.extxyz \
  --relax=True \
  --structure_matcher='disordered' \
  --save_as=$RESULTS_PATH/metrics_detailed.json \
  --save_detailed_as=$RESULTS_PATH/detailed_metrics_full.json \
  --structures_output_path=$RESULTS_PATH/relaxed_structures_full.extxyz \
  --energy_correction_scheme="TRI2024"

 # I just uploaded metrics.json to this repository.
# If you need other files (detailed_metrics_full.json, relaxed_structures_mattersim.extxyz), email me at hafsaraza2002@gmail.com.
