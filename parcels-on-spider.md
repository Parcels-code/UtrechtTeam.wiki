# Parcels on Spider

> Spider is a dynamic, flexible and customisable platform hosted locally at SURF. It is optimised for collaboration and supported by an ecosystem of tools that allow data-intensive projects to be launched quickly and easily.
> - [SURF: High-performance data processing](https://www.surf.nl/en/services/compute/high-performance-data-processing)

The Parcels team also uses Spider, an HPC system from SURF. Access to the system is similar in some ways to accessing and working with Lorenz (in terms of creating and uploading an SSH key, and using SLURM commands). 

There is, however, a key difference in that the file system Spider uses is a distributed file system called [CEPH](https://en.wikipedia.org/wiki/Ceph_(software)). For performance reasons, Python code (which in general consists of many small files) needs to be containerized before being run on Spider. This is the case with Parcels. But first, let's get set up.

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

## Setting up an experiment

TODO: Wait for Layla to come back about containerizing and Spider



