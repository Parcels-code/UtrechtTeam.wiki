> Spider is a dynamic, flexible and customisable platform hosted locally at SURF. It is optimised for collaboration and supported by an ecosystem of tools that allow data-intensive projects to be launched quickly and easily.  
> \- [SURF: High-performance data processing](https://www.surf.nl/en/services/compute/high-performance-data-processing)

The Parcels team also uses Spider, an HPC system from SURF. Access to the system is similar in some ways to accessing and working with Lorenz (in terms of creating and uploading an SSH key, and using SLURM commands).

There is, however, a key difference in that the file system Spider uses is a distributed file system called [CEPH](<https://en.wikipedia.org/wiki/Ceph_(software)>). For performance reasons, Python code (which in general consists of many small files) needs to be containerized before being run on Spider. This is the case with Parcels. But first, let's get set up.

## Spider account setup

- Request an account on Spider (by emailing e.vansebille@uu.nl )
- Follow the ["Getting Started" page](https://doc.spider.surfsara.nl/en/latest/Pages/getting_started.html#) in the Spider docs
- Install Pixi for your user account https://pixi.prefix.dev/latest/installation/ , then re-source the shell (or log out and in again)

## Setting SSH config

Similar to Lorenz, we can update our SSH config to make connecting easier.

```
Host spider
   hostname spider.surf.nl
   user YOUR_USERNAME

Host spider-short
   HostName spider.surf.nl
   User YOUR_USERNAME
   RequestTTY yes
   RemoteCommand /usr/bin/srun --partition=short --time=3:00:00 -c 1 --ntasks-per-node=1 --pty bash -i -l

```

Note that `spider.surf.nl` (and hence also the `spider` alias) is a UI node (or a "head" node in Lorenz terms). This node shouldn't be used for computations.

## Managing data on Spider

Home directories on Spider have a relatively small quota, so avoid storing much data there. 

Instead, use `/project/parcels/Share/`. Create a subdirectory with your name there for shoring input and output data.

## Running Parcels on Spider

To set up an experiment, first enter a compute node (e.g., by using `ssh spider-short` to enter a short partition as defined above), then create a `pixi.toml` file (e.g., using `pixi init`) and run `pixi lock` to create the lockfile.

A container definition (`.def`) file instructs `apptainer` how to build an image. Create a `parcels.def` file with the following contents:

```
Bootstrap: docker
From: ghcr.io/prefix-dev/pixi:latest

%files
  pixi.toml /app/pixi.toml
  pixi.lock /app/pixi.lock

%post
  cd /app
  pixi install --locked
  pixi shell-hook -s bash > /app/activate.sh

%runscript
  exec /bin/bash -c '. /app/activate.sh && exec "$@"' bash "$@"
```

Then build the container with `apptainer build --fakeroot parcels.sif parcels.def`.

> [!NOTE]
> Building a container might take a few minutes.

Then you can run the container with `apptainer run parcels.sif python your_script.py​`.

> [!NOTE]
> If you want to also access the `/project/parcels` directory, add the following to the run command: `--bind /project/parcels:/project/parcels`

If you're iterating on your scripts, you don't need to update the container (as they're stored outside the container). If you change the dependencies in `pixi.toml`, you will need to rebuild your container.

## Running on a GPU on Spider

To run on the NVIDIA GPUs on Spider, install CuPy in the container and request a GPU through SLURM. 

Add CuPy and CUDA to `pixi.toml`, using the conda-forge channel:

```toml
[workspace]
name = "parcels-gpu"
channels = ["conda-forge"]
platforms = ["linux-64"]

[dependencies]
python = "3.14.*"
cuda-version = "12.*"
cupy = ">=14.1"

[pypi-dependencies]
parcels = ">=4.0.5"
```

If you already have a `pixi.toml`, add the dependencies to its existing sections instead. Use the conda-forge `cupy` package, rather than the PyPI source package, to avoid compiling CuPy yourself.

Update the lockfile and build the container using the `parceld.def` file above:

```bash
pixi lock
apptainer build --fakeroot parcels-gpu.sif parcels.def
```

Submit a job such as the following with `sbatch gpu-job.sh`. Adjust the partition, GPU type, memory and time to your needs:

```bash
#!/bin/bash
#SBATCH --job-name=parcels-gpu
#SBATCH --partition=gpu_a100_22c
#SBATCH --gres=gpu:a100:1
#SBATCH --cpus-per-task=6
#SBATCH --mem=8G
#SBATCH --time=01:00:00

set -euo pipefail
cd "$SLURM_SUBMIT_DIR"

apptainer run --nv --bind /project/parcels:/project/parcels \
  parcels-gpu.sif python your_script.py
```
