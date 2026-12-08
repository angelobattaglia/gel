// solve.h: the two triangular solvers used by gel (their code is in src/solve.cpp).

// This "include guard" makes sure the compiler reads this file only once,
// even if it is #included more than once.
#ifndef SOLVE_H
#define SOLVE_H

// Solves U x = b, with U an n x n upper triangular matrix (backward substitution).
// The result is written into x, which is also returned.
double *solve_backward(double **U, double *b, double *x, int n);

// Solves L x = b, with L an n x n lower triangular matrix (forward substitution).
// The result is written into x, which is also returned.
double *solve_forward(double **L, double *b, double *x, int n);

#endif
