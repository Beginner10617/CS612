#!/bin/zsh
set -e
name="${1}_test.v"
iverilog -o $1.vvp $1.v $name
vvp $1.vvp
