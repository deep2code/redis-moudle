#!/bin/bash
set -e
name=echo
rm -rf ${name}.o ${name}.so
gcc -fPIC -Wall -Wextra -O2 -std=c99 -c -o ${name}.o ${name}.c
gcc -shared -o ${name}.so ${name}.o
echo "Build successful: ${name}.so"
