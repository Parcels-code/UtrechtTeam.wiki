# Gemini
## How to connect to gemini?
* Type ssh yoursolisid@gemini.science.uu.nl and enter your solis-password
* If you don't want to do this again every time, create a config-file in ~/.ssh/

## Running jobs on gemini
You can run your codes with python just as usual: python your_file.py. However, this will run the file on the front node, which is not good practice. You can use it for a very short test, but not for a large run. For larger runs, submit a job with qsub (http://gridscheduler.sourceforge.net/htmlman/htmlman1/qsub.html). See this
[example](files/examplejob.sh "examplejob.sh") for an example. To submit a job, use `qsub -V examplejob.sh`.

## Useful commands for submitted jobs
* `qstat` displays the jobs you are currently running
* `qdel 123` to kill the job with id 123 (you can see the id when using qstat). You can of course only kill your own jobs.

## Hydrodynamic data on gemini
Our data is stored in `/data2/imau/oceanparcels`.

## Space and scratch directories
You have only very limited space in your home directory on gemini. If you write large files, write them to your scratch directory: `/scratch/yourname`. If this directory does not exist, create it with `mkdir /scratch/yourname`.

## Copying files between your local computer and gemini
Use `scp` or `rsync`. E.g. type on your local computer `scp wichm003@gemini.science.uu.nl:/home/staff/wichm003/file ./` to copy the file `file` to your computer.

## The two nodes


## Working with parcels
There are two options to work with parcels on gemini: with your local parcels version or with the parcels module available on gemini. In either case, jobs need to be submitted with the `-V` option: `qsub -V jobscript.sh`.
1. Use your local version, i.e. just as on your own computer. In order to do that, you need to add the parcels directory to your PYTHONPATH in your ~/.bashrc. E.g: `export PYTHONPATH="$PYTHONPATH:/home/staff/wichm003/parcels"`.
2. Use the parcels module available on gemini. Type (or add to your .bashrc) the command `module load parcels`. To display the available modules, type `module avail`. Other options for modules are displayed after logging in to gemini.  


