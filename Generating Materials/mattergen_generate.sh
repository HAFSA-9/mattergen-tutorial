# Generation of materials (MatterGen)
# --> I used the Multiple property-conditioned generation model to generate 50 structures.

# Commands:

export MODEL_NAME=chemical_system_energy_above_hull
export RESULTS_PATH="results/$MODEL_NAME/"   

mattergen-generate $RESULTS_PATH \
    --pretrained-name=$MODEL_NAME \
    --batch_size=50 \
    --num_batches=1 \
    --properties_to_condition_on="{'energy_above_hull': 0.02, 'chemical_system': 'Li-F'}" \
    --diffusion_guidance_factor=2.0
# energy_above_hull is the stability scale (set this parameter carefully).
# Total structures = batch_size x num_batches = 50 x 1 = 50

# --diffusion_guidance_factor=2.0
#   0.0  = unconditional generation (ignores property targets)
#   2.0  = balanced — good adherence to targets with reasonable diversity (recommended)
#   >2.0 = stronger conditioning, but less diversity and realism
#   Reference: https://sander.ai/2022/05/26/guidance.html

# Output:
#   generated_crystals_cif.zip   : a ZIP file containing a single .cif file per generated structure (CIF files are in Materials CIFs)
#   generated_crystals.extxyz    : a single file containing the individual generated structures as frames
#   generated_trajectories.zip   : a ZIP file containing a .extxyz file per generated structure,
#                                    which contains the full denoising trajectory for each structure
#                                    (if --record-trajectories == True, which is the default)
