#!/bin/bash
set -e

# Clean old files
rm -f *.x nine*.out

# Compile.
# Add your actual source/object files for sixj and mod_fact here.
gfortran \
    test_ninej_highJ.f90 \
    ninej.f90 \
    sixj.f90 \
    mod_fact.f90 \
    mod_constantes.f90 \
    -o test_ninej_highJ.x

# Run
./test_ninej_highJ.x

echo "Done. Output written to ninej_highJ_test.out"

rm -f test_sixj_highJ.x sixj_highJ_test.out

gfortran\
    test_sixj_highJ.f90 \
    sixj.f90 \
    mod_fact.f90 \
    -o test_sixj_highJ.x

./test_sixj_highJ.x

echo "Done. Output written to sixj_highJ_test.out"

