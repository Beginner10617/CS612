#!/bin/zsh
set -e
iverilog -o sim.vvp src/* test/$1.v
vvp sim.vvp
