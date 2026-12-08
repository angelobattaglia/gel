# gel: a Gaussian Elimination command line tool

`gel` solves the linear system Ax = b with Gaussian elimination and partial
pivoting (PA = LU). A is either read from a text file, or it is the n x n
Hilbert matrix: A[i][j] = 1/(i+j+1), with i and j starting from 0. Each
element of b is the sum of a row of A, so the exact solution is
x = (1, 1, ..., 1), which makes the rounding errors easy to see.

Hilbert matrices are very ill-conditioned, so the error grows fast with n:
from about n = 12 the computed x is far from all ones. That comes from the
matrix, not from a bug.

Feel free to improve this algorithm.

## Compiling `gel`

You need `g++` and `make`. In the project folder, run

```sh
make
```

This builds the `gel` program. `make clean` deletes it and the `.o` files.

On Windows with MinGW the command is `mingw32-make` (and `mingw32-make clean`),
and the program is called `gel.exe`.

### Static or dynamic linking

`gel` is linked dynamically. The link line of the Makefile
(`g++ src/main.o src/solve.o -o gel`) has no `-static` option, so `g++` uses
its default: the program loads the runtime libraries it needs when it starts.

With MinGW (GCC 6.3.0) on Windows, `gel.exe` needs `KERNEL32.dll` and
`msvcrt.dll`, which come with Windows, and `libgcc_s_dw2-1.dll`, which comes
with MinGW. To run `gel.exe` on a computer without MinGW, copy that DLL next
to it, or link statically after `mingw32-make`:

```sh
g++ src/main.o src/solve.o -static -o gel.exe
```

Then `gel.exe` only needs the two Windows DLLs. `objdump -p gel.exe` lists
them (the lines that start with `DLL Name`).

On Linux and macOS `g++` also links dynamically by default: `ldd gel` (Linux)
or `otool -L gel` (macOS) lists the shared libraries.

## Running `gel`

```sh
./gel
```

asks for n and uses the n x n Hilbert matrix.

```sh
./gel example.txt
```

reads A from the file: n x n numbers separated by spaces or new lines,
usually one matrix row per line, with decimal points (`0.5`, not `0,5`).
See `example.txt`. MATLAB (`save('A.txt', 'A', '-ascii', '-double')`),
Python (`numpy.savetxt('A.txt', A)`) and R (`write.table(A, 'A.txt',
row.names = FALSE, col.names = FALSE)`) all write files in this format.

On Windows, in PowerShell, type `.\gel.exe` instead of `./gel`.

`gel` then prints the matrix, the matrix after the elimination
(L and U stored together), the pivot vector and the solution x.

## Installing `gel`

The `install` rule of the Makefile copies `gel` to `/usr/local/bin`:

```sh
sudo make install
```

## Documentation

The `doc` folder explains the mathematics behind `gel`, with small 3 x 3 and
4 x 4 matrices:

- `matematica_gel.pdf`, in Italian, and its LaTeX source `matematica_gel.tex`
- `gel_math.pdf`, in English, and its LaTeX source `gel_math.tex`

The two versions have the same content: how elimination with partial
pivoting builds PA = LU, how forward and backward substitution then find x,
a step by step run on `example.txt` and on a 4 x 4 matrix with three row
swaps, why the Hilbert matrix loses precision (its condition number), why
`gel` only accepts square matrices, and five exercises with worked
solutions. Every example was checked against the output of `gel`.

To rebuild a PDF, run pdfLaTeX twice in the `doc` folder (the second run
fixes the page numbers in the cross-references):

```sh
pdflatex gel_math.tex
pdflatex gel_math.tex
```

## To do

- Also read CSV files, if needed.
