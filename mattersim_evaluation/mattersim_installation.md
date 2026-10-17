# MatterSim Installation on Alliance Canada Cluster (GPU)

A step-by-step guide to install and run [MatterSim](https://github.com/microsoft/mattersim) on the Digital Research Alliance of Canada (Alliance) HPC cluster using a GPU node.

---

## Prerequisites

Request an interactive GPU session before starting:

```bash
salloc --time=0:30:00 --gres=gpu:a100:1 --mem=16G --account=your_account
```

> **Note:** Replace `your_account` with your actual Alliance account name.  
> To find your account: `sshare -l -u $USER`

---

## Step 1 — Check Module Availability

```bash
module avail python
module avail cuda
module avail gcc
```

---

## Step 2 — Load Modules

```bash
module load python/3.12    # Python >= 3.12 required
module load cuda/12.2
module load gcc/12
```

---

## Step 3 — Create a Virtual Environment

A virtual environment avoids package version conflicts.

```bash
python -m venv ~/mattersim_env
source ~/mattersim_env/bin/activate
pip install --upgrade pip
```

> **Tip:** Every new session requires reactivating the environment:
> ```bash
> module load python/3.12
> source ~/mattersim_env/bin/activate
> ```

---

## Step 4 — Install PyTorch with CUDA Support

```bash
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121
```

---

## Step 5 — Verify PyTorch + CUDA

```bash
python -c "import torch; print('CUDA available:', torch.cuda.is_available())"
```

Expected output:
```
CUDA available: True
```

---

## Step 6 — Install MatterSim

**Option A — Install from PyPI (recommended):**

```bash
pip install mattersim
```

**Option B — Install from source (latest version):**

```bash
git clone https://github.com/microsoft/mattersim.git
cd mattersim
pip install -e .
```

---

## Step 7 — SLURM Job Script

Create a file `slurm_job.sh`:

```bash
#!/bin/bash
#SBATCH --job-name=mattersim
#SBATCH --time=01:00:00
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=4
#SBATCH --gres=gpu:a100:1
#SBATCH --mem=32G
#SBATCH --account=your_account       # <-- change this

module load python/3.12
module load cuda/12.2
module load gcc/12

source ~/mattersim_env/bin/activate

python your_script.py
```

Submit the job:

```bash
sbatch slurm_job.sh
squeue -u $USER    # check job status
```

---

## Step 8 — Test Script

Create `your_script.py`:

```python
import torch
from loguru import logger
from ase.build import bulk
from ase.units import GPa
from mattersim.forcefield import MatterSimCalculator

device = "cuda" if torch.cuda.is_available() else "cpu"
logger.info(f"Running MatterSim on {device}")

si = bulk("Si", "diamond", a=5.43)
si.calc = MatterSimCalculator(device=device)

logger.info(f"Energy (eV)          = {si.get_potential_energy()}")
logger.info(f"Energy per atom      = {si.get_potential_energy() / len(si)}")
logger.info(f"Forces on first atom = {si.get_forces()[0]}")
logger.info(f"Stress[0][0] (eV/A3) = {si.get_stress(voigt=False)[0][0]}")
logger.info(f"Stress[0][0] (GPa)   = {si.get_stress(voigt=False)[0][0] / GPa}")
```

---

## Available GPU Types on This Cluster

| GPU Type | Count | Flag |
|---|---|---|
| H100 80GB | 232 | `--gres=gpu:h100:1` |
| A100 | 16 | `--gres=gpu:a100:1` |
| A5000 | 44 | `--gres=gpu:a5000:1` |
| T4 | 28 | `--gres=gpu:t4:1` |

> **Important:** Always specify the GPU type. Using `--gres=gpu:1` alone will cause a submission error.

---

## Common Issues

| Error | Fix |
|---|---|
| `CUDA not available` | Make sure you are on a GPU node (`salloc` with `--gres`) |
| `csv-to-dataset: command not found` | This is a MatterGen tool — install MatterGen separately |
| `FutureWarning: torch.jit.script` | Just a warning, not an error — safe to ignore |
| `Batch job submission failed` | Specify GPU type e.g. `--gres=gpu:a100:1` |

---

## References

- [MatterSim GitHub](https://github.com/microsoft/mattersim)
- [Alliance Cluster Documentation](https://docs.alliancecan.ca)
- [PyTorch CUDA Installation](https://pytorch.org/get-started/locally/)
