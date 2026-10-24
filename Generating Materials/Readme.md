# Mattergen GPU Experiments

## Background

Before using Mattergen, it helps to get some idea of how generative AI
diffusion models work. You can read this
[review](https://drive.google.com/file/d/1SItceDVEOP13lHqNqL45Wv4o3GuHMriu/view?usp=sharing)
— it is very helpful.

After that, you can look at how the Mattergen model works. This
[paper](https://www.nature.com/articles/s41586-025-08628-5) is helpful
for understanding the workflow, findings, and limitations of the model.
Mattergen is trained on DFT-based datasets such as
[Materials Project](https://materialsproject.org/) and
[Alexandria](https://alexandria.icams.rub.de/).

## Installation

### Mattergen

Install the model exactly as described on the
[GitHub page](https://github.com/microsoft/mattergen).

### MatterSim (for evaluation)

Install MatterSim if you want to use **MatterSim-v1-5M** or a newer
version. If you are fine with the default, you do not need to install
anything — Mattergen uses **MatterSim-v1-1M** automatically.

## Structure Generation

Generate structures using the unconditional or conditional base model:

```bash
# See mattergen_generate.sh for the full commands
```

## Evaluation

Evaluate the generated structures:

```bash
# See materials_evaluation.sh for the full commands
```

After evaluation, results are saved to `metrics.json`.

The key metric is **SUN = Stability + Uniqueness + Novelty**.

## Tips

> **Hint:** Try varying `diffusion_guidance_factor` (e.g. `2.0`) — the
> effect on output quality and diversity can be surprising.

- The authors generate **32,768 structures** in a single run and filter
  down to a small set of promising candidates (see supporting PDF,
  **section D.10.3**).
- **Start small** — generate a few hundred structures first to validate
  your setup, then scale up to thousands for meaningful results.
