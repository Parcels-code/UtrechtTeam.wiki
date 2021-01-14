## Purpose of this document
Oceanographic Research projects like MSc and PhD theses often include months or years of modelling and data analysis. Ocean and Climate scientists are often very adept at building complex software to model and analyze the physical phenomena they study. Because this code is a very valuable component of the research, students are asked to comply with [high standards of quality and transparency to make their work publically available](https://github.com/OceanParcels/UtrechtTeam/wiki/Research-Data-Management-Plan-for-OceanParcels). Most of them have not had extensive formal training in scientific computing however. This makes it a daunting task to start writing months or years of reliable and maintainable scientific code. To help each other with the workflow and development of good coding habits, this document collects ideas, good practices and challenging problems.

## Literature
Software Carpentry https://doi.org/10.1371/journal.pbio.1001745

## Tips
### Version Control

### Structure your programming workflow
#### Repositories, data flow
#### Parcels General Structure

### Working on different systems

### Levels of refactoring

### Version documentation
#### Python Environment
YML file
Jupyter Extension version_information
#### Parcels Simulation Metadata
When you run a Parcels simulation, you are creating new data to analyse. For reproducibility and clarity, it is important that the new data include metadata about the parameters and settings that are used to create the data. Good naming conventions for your datafiles is an important start to differentiate simulations, but a more robust way to document the simulation is to use the parcels method [`ParticleFile.add_metadata()`](https://oceanparcels.org/gh-pages/html/#parcels.particlefile.ParticleFile.add_metadata). 

If you are working from within a git repository, a quick way to be able to document the version of the kernels and preprocessing software in a parcels simulation is to include the hash or tag that points to the latest commit. To do this, you first have to find the commit label and then store it in the `ParticleFile`:
```
import subprocess

label = subprocess.check_output(["git", "describe", "--always"]).strip()

output_file = ParticleFile(name, ...)
output_file.add_metadata('git_hash', label)
```



