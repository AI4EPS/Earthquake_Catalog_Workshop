#!/bin/bash
set -x
sudo apt update
sudo apt install gfortran -y
conda env create -f env.yaml --prefix .conda/quakeflow || exit 1

source activate .conda/quakeflow

git clone --recursive https://github.com/AI4EPS/QuakeFlow.git notebooks/QuakeFlow/
cd notebooks/QuakeFlow/PhaseNet && git checkout master && cd ../
