#!/bin/bash
# Usage: ./run.sh <path/to/file>  (with or without .cob extension)
src="${1%.cob}.cob"
name=$(basename "${1%.cob}")
mkdir -p output
cobc -x "$src" -o "output/$name" && "output/$name"
