#!/bin/zsh
set -e
iverilog -o sim.vvp src/$1.v test/$1.v
vvp sim.vvp
