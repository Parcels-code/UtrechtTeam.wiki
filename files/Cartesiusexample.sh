#!/bin/bash
#SBATCH -t 10:00:00
#SBATCH -N 1

python PointRelease.py -name Run1 -kernel PN &
sleep 5
python PointRelease.py -name Run1 -kernel IN -stokestau 10 &
sleep 5
python PointRelease.py -name Run1 -kernel IN -stokestau 5 &
sleep 5
python PointRelease.py -name Run1 -kernel IN -stokestau 1 &
sleep 5
python PointRelease.py -name Run1 -kernel SN &
sleep 5
# wait until all background processes are ended:

wait 
