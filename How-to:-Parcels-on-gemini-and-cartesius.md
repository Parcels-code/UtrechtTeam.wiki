# Gemini
## How to connect to gemini?
* Type ssh yoursolisid@gemini.science.uu.nl and enter your solis-password
* If you don't want to do this again every time, create a config-file in ~/.ssh/
* To disconnect, type `exit`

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

## The two nodes (important if you don't find your output files in scratch!)
There are two nodes available on gemini, called **science-bs35** and **science-bs36**. After connecting to gemini, you will be logged in to bs35. To switch to bs36, type `ssh science-bs36`, and `exit` to go back. Importantly, you have different scratch-directories on both nodes. If you just submit your job as explained above, either one of the nodes could be used, so check both scratch-directories if you are missing output files. If you want to submit to a specific node, use the `-l hostname=<nodename>` option: `qsub -l hostname=science-bs36 -V TestSubmit.sh`. If you use the parcels module, note that it might be necessary to load the parcels module from the same terminal window on the node you want to execute from. Also note that the parcels versions on both nodes are not necessarily the same.

## Working with parcels
There are two options to work with parcels on gemini: with your local parcels version or with the parcels module available on gemini. In either case, jobs need to be submitted with the `-V` option: `qsub -V jobscript.sh`.
1. Use your local version, i.e. just as on your own computer. In order to do that, you need to add the parcels directory to your PYTHONPATH in your ~/.bashrc. E.g: `export PYTHONPATH="$PYTHONPATH:/home/staff/wichm003/parcels"`.
2. Use the parcels module available on gemini. Type (or add to your .bashrc) the command `module load parcels`. To display the available modules, type `module avail`. Other options for modules are displayed after logging in to gemini.  


