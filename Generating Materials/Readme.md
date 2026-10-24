# Mattergen GPU Experiments

## Background

Before using Mattergen, it helps to get some idea of how generative AI
diffusion models work. You can read this review — it is very helpful.

After that, you can see how the Mattergen model works. This model is
basically trained on DFT-based datasets such as Materials Project and
Alexandria.

Here is the GitHub repository.

## Installation

### Mattergen

I loaded the model on GPU and used it — it works well on GPU.

There is also a method to use it on CPU, as explained here.

Otherwise, install the model exactly as described on the GitHub page.

After that, install MatterSim for evaluation. However, if you want to
use the default MatterSim version, you do not need to install it — by
default this model is used: MatterSim-v1-1M.

## Structure Generation

You can generate structures using the unconditional and conditional
base model with these commands: (check mattergen_generate.sh)


## Evaluation

You can evaluate like this:

(check materials evaluation.sh)

After evaluation by the Mattersim default model, you will get the results (metrics.json). 

## Tips

**Hint:** Vary `diffusion_guidance_factor=2.0` and you will see
surprising results.

My recommendation is to generate thousands of materials at one time
(also discussed in supporting PDF, section D.10.3). The authors also
generate 32,768 structures and after filtering you get a few
structures. But first try with a small number of structure generations,
then increase the number gradually.
