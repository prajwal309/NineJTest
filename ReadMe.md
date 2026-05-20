# ninej / sixj High-J Test Workspace

This folder contains Fortran and Python tests for Wigner 6-j and 9-j symbol evaluation at high angular momentum values (up to J=150).

## What This Test Does

1. Computes Wigner 6j and 9j values with local Fortran implementations.
2. Runs dedicated high-J test programs for both symbols.
3. Optionally compares behavior with SymPy reference scripts.
4. Stores results in text output files for inspection.

## Quick Run

From this folder:

```bash
bash Compile.sh
```

This compiles and runs:

- `test_ninej_highJ.f90` -> output file `ninej_highJ_test.out`
- `test_sixj_highJ.f90` -> output file `sixj_highJ_test.out`

## Python Reference Runs (Optional)

If SymPy is installed:

```bash
python3 Python6JTest.py
python3 Python9JTest.py
```

These generate:

- `sympy_sixj_test.out`
- `sympy_ninej_test.out`

## Notes on Conventions

- The Fortran `sixj` function uses argument order `sixj(a,b,e,d,c,f)` corresponding to the symbol `{ a b e ; d c f }`.
- `ninej.f90` computes 9j using a contraction/summation over three 6j terms.
- Current code is written for integer angular momentum values (not half-integers).

## File-by-File Description

### Build and Documentation

- `Compile.sh`: Build-and-run shell script for both high-J Fortran test executables.
- `ReadMe.md`: Project documentation (this file).

### Main Fortran Implementations

- `sixj.f90`: Current Fortran implementation of Wigner 6j using log-factorial / Racah summation.
- `ninej.f90`: Current Fortran implementation of Wigner 9j via contraction of three 6j symbols.

### Fortran Modules

- `mod_constantes.f90`: Constants and shared parameters (`dp`, `qp`, `pi`, etc.).
- `mod_fact.f90`: Declares factorial-log table storage (`fact`) and module container used by symbol routines.

### High-J Test Drivers

- `test_sixj_highJ.f90`: Test program for 6j values over multiple high-J cases.
- `test_ninej_highJ.f90`: Test program for 9j values over symmetric and mixed high-J cases.

### Alternative / Legacy Fortran Sources

- `sixj_OLD.f90`: Older 6j implementation variant (legacy style, historical code path).
- `ninej_OLD.f90`: Older 9j implementation variant based on historical contraction workflow.
- `sixj_Test.f90`: Alternate 6j implementation draft used for testing.
- `sixj_Tested1.f90`: Another tested 6j variant (very similar structure to `sixj_Test.f90`).
- `sixj_co2h2.f90`: Placeholder file (currently empty).

### Python Reference Scripts

- `Python6JTest.py`: Uses SymPy `wigner_6j` to generate high-J reference outputs.
- `Python9JTest.py`: Uses SymPy `wigner_9j` to generate high-J reference outputs.

### Generated Build Artifacts / Binary Files

- `mod_constantes.mod`: Compiled module interface for `mod_constantes`.
- `mod_fact.mod`: Compiled module interface for `mod_fact`.
- `test_sixj_highJ.x`: Compiled executable for 6j high-J test.
- `test_ninej_highJ.x`: Compiled executable for 9j high-J test.

## Typical Output Files

After running tests, you should see files like:

- `sixj_highJ_test.out`
- `ninej_highJ_test.out`
- `sympy_sixj_test.out` (if Python script is run)
- `sympy_ninej_test.out` (if Python script is run)

## Suggested Validation Workflow

1. Run `bash Compile.sh`.
2. Run Python scripts for reference values.
3. Compare Fortran outputs with SymPy outputs for selected rows/cases.
4. Focus on high-J and near-boundary triangle-condition cases for stability checks.
