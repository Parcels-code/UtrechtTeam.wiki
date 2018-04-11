#/bin/sh

# SGE: the job name
#$ -N myStommelRun
#
# The requested run-time, expressed as (xxxx sec or hh:mm:ss)
#$ -l h_rt=00:02:00
#
# SGE: your Email here, for job notification
#$ -M your_email@uu.nl
#
# SGE: when do you want to be notified (b : begin, e : end, s : error)?
#$ -m e
#
# SGE: ouput in the current working dir
#$ -cwd    
#
cd /home/staff/wichm003/parcels/parcels/examples
python example_stommel.py
