#!/bin/bash

# Multiple Property-Conditioned Generation
# Generates 50 structures for Li-O system conditioned on energy_above_hull = 0.05 eV/atom
# Total structures = batch_size x num_batches = 50 x 1 = 50

export MODEL_NAME=chemical_system_energy_above_hull
export RESULTS_PATH="results/$MODEL_NAME/"

mattergen-generate $RESULTS_PATH \
    --pretrained-name=$MODEL_NAME \
    --batch_size=50 \
    --num_batches=1 \
    --properties_to_condition_on="{'energy_above_hull': 0.05, 'chemical_system': 'Li-O'}" \
    --diffusion_guidance_factor=2.0

# --diffusion_guidance_factor:
#   0.0  = unconditional generation
#   2.0  = balanced (used here) — adheres to target properties but keeps diversity
#   >2.0 = stronger conditioning, less diversity and realism
#   Reference: https://sander.ai/2022/05/26/guidance.html

# Output files (saved to $RESULTS_PATH):
#   generated_crystals_cif.zip      -> one .cif file per structure
#   generated_crystals.extxyz       -> all structures in one file
#   generated_trajectories.zip      -> full denoising trajectory per structure (default: on)
