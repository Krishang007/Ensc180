# Assignment 4 · Curve fitting and nonlinear equations

## Q1 · Does a smaller error guarantee a better model?

The [curve fitting experiment](assign4_Q1.m) fits degrees one through four to five observations. A fourth-degree polynomial can pass through all five distinct sample positions. Its near-zero error at those points tells us little about predictions between them.

**References** · Lecture 9, Interpolation and Regression · [polyfit](https://www.mathworks.com/help/matlab/ref/polyfit.html)

## Q2 · Where do two equations agree?

The [symbolic solution](assign4_Q2.m) finds pairs of coordinates that satisfy two nonlinear equations. Each real solution is an intersection of the two curves. Substitution checks both equations directly, while the plot shows where their intersections lie.

**References** · Lecture 10, Symbolic Computations · [solve](https://www.mathworks.com/help/symbolic/sym.solve.html)
