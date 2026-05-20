#!/usr/bin/env python3

from sympy.physics.wigner import wigner_6j
from sympy import N

outfile = "sympy_sixj_test.out"

with open(outfile, "w") as f:

    f.write("Testing SymPy wigner_6j up to J=150\n")
    f.write("Columns:\n")
    f.write("a b c d e f value\n\n")

    # ---------------------------------------------------------
    # Symmetric high-J cases
    # { a b c }
    # { d e f }
    # ---------------------------------------------------------

    for j in range(0, 151, 5):

        a = j
        b = 1
        c = j

        d = j
        e = 1
        f2 = j

        try:
            val = wigner_6j(a,b,c,
                            d,e,f2)

            val_float = float(N(val, 30))

            f.write(
                f"{a:4d} {b:4d} {c:4d} "
                f"{d:4d} {e:4d} {f2:4d} "
                f"{val_float: .16e}\n"
            )

        except Exception as err:
            f.write(
                f"{a:4d} {b:4d} {c:4d} "
                f"{d:4d} {e:4d} {f2:4d} "
                f"ERROR: {err}\n"
            )

    f.write("\n")
    f.write("Mixed high-J tests\n\n")

    # ---------------------------------------------------------
    # Mixed high-J tests
    # ---------------------------------------------------------

    for j in range(10, 151, 10):

        a = j
        b = j - 1
        c = 1

        d = j
        e = j
        f2 = 2

        try:
            val = wigner_6j(a,b,c,
                            d,e,f2)

            val_float = float(N(val, 30))

            f.write(
                f"{a:4d} {b:4d} {c:4d} "
                f"{d:4d} {e:4d} {f2:4d} "
                f"{val_float: .16e}\n"
            )

        except Exception as err:
            f.write(
                f"{a:4d} {b:4d} {c:4d} "
                f"{d:4d} {e:4d} {f2:4d} "
                f"ERROR: {err}\n"
            )

    f.write("\n")
    f.write("Near-boundary valid high-J tests\n\n")

    # ---------------------------------------------------------
    # Near-boundary cases: useful for catching instability
    # ---------------------------------------------------------

    for j in range(20, 151, 10):

        a = j
        b = j
        c = 2*j - 2

        d = j
        e = j
        f2 = 2

        try:
            val = wigner_6j(a,b,c,
                            d,e,f2)

            val_float = float(N(val, 30))

            f.write(
                f"{a:4d} {b:4d} {c:4d} "
                f"{d:4d} {e:4d} {f2:4d} "
                f"{val_float: .16e}\n"
            )

        except Exception as err:
            f.write(
                f"{a:4d} {b:4d} {c:4d} "
                f"{d:4d} {e:4d} {f2:4d} "
                f"ERROR: {err}\n"
            )

print(f"Done. Results written to {outfile}")