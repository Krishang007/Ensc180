# Engineering analysis formulas

This AI-assisted study guide draws on the lecture-ordered formula sheet, mathematical master guide and method-selection notes in the personal ENSC 180 collection. Lecture numbers refer to ENSC 180 at SFU. The links lead to MathWorks documentation.

## Lectures 1–4 · Arrays, statistics and files

For $N$ observations with mean $\bar{x}=\frac{1}{N}\sum_i x_i$, the sum of squared deviations is $S=\sum_i (x_i-\bar{x})^2$.

| Quantity | Formula | MATLAB |
| --- | --- | --- |
| Population variance | $S/N$ | `var(x,1)` |
| Sample variance for $N>1$ | $S/(N-1)$ | `var(x,0)` |
| Mean absolute error | $\frac{1}{N}\sum_i \lvert x_i-\hat{x}_i\rvert$ | `mean(abs(x(:)-y(:)))` |
| Mean squared error for real data | $\frac{1}{N}\sum_i (x_i-\hat{x}_i)^2$ | `mean((x(:)-y(:)).^2)` |

A constant offset changes the mean and leaves variance unchanged. Multiplying every value by $a$ scales the variance by $a^2$.

MATLAB stores columns consecutively. In an array with $m$ rows, entry $(i,j)$ has linear index $i+(j-1)m$. A raw $m\times n$ array of real doubles occupies $8mn$ bytes without a header. The dimensions and precision matter when reading it with [fread](https://www.mathworks.com/help/matlab/ref/fread.html).

## Lectures 5–6 · Counting and probability

Ask whether order matters and whether a choice can repeat. For $k$ selections from $n$ distinct objects, with $0\le k\le n$ when sampling without replacement,

| Selection | Count |
| --- | --- |
| Ordered, repeats allowed | $n^k$ |
| Ordered, no repeats | $n!/(n-k)!$ |
| Unordered, no repeats | $\binom{n}{k}=n!/[k!(n-k)!]$ |

Each unordered group has $k!$ orderings. This gives a quick check against [nchoosek](https://www.mathworks.com/help/matlab/ref/nchoosek.html).

**Conditional probability.** When $P(B)>0$, $P(A\mid B)=P(A\cap B)/P(B)$. For independent events, $P(A\cap B)=P(A)P(B)$.

**Binomial model.** For $n$ independent trials with the same success probability $p$,

$$
P(X=k)=\binom{n}{k}p^k(1-p)^{n-k},\qquad E[X]=np,\qquad \mathrm{Var}(X)=np(1-p).
$$

**Normal model.** For standard deviation $\sigma>0$, the standardized score is $z=(x-\mu)/\sigma$. The probability between two bounds is the difference of their cumulative probabilities. In MATLAB, use [normcdf](https://www.mathworks.com/help/stats/normcdf.html) at each bound with the same mean and standard deviation.

## Lecture 7 · Linear systems and least squares

For $Ax=b$, the residual $r=b-A\hat{x}$ measures how closely a candidate satisfies the equations. If no exact solution exists, least squares minimizes $\lVert r\rVert_2^2$. At a minimum for real data, $A^Tr=0$. The remaining error is perpendicular to every column of $A$.

MATLAB’s [left division](https://www.mathworks.com/help/matlab/ref/double.mldivide.html) solves the system directly. A small residual can coexist with an inaccurate solution when the matrix is ill-conditioned.

## Lecture 8 · Complex numbers and transforms

For $z=a+ib$, the magnitude is $\sqrt{a^2+b^2}$ and the phase is $\operatorname{atan2}(b,a)$ for nonzero $z$. The discrete Fourier transform is

$$
X_k=\sum_{n=0}^{N-1}x_n e^{-2\pi i kn/N}.
$$

At sample rate $f_s$, adjacent bins are $f_s/N$ Hz apart. Bin zero is MATLAB element 1. The [FFT](https://www.mathworks.com/help/matlab/ref/fft.html) computes these coefficients efficiently.

For an orthonormal cosine transform matrix $T$, a square image block $B$ becomes $C=TBT^T$. Inversion gives $B=T^TCT$. Quantization with positive step $\Delta$ replaces each coefficient $c$ by $\Delta\operatorname{round}(c/\Delta)$. The rounding error per coefficient is at most $\Delta/2$. See [dct](https://www.mathworks.com/help/signal/ref/dct.html).

## Lectures 9–10 · Fitting, interpolation and roots

**Interpolation** estimates a value between two known points with distinct horizontal coordinates.

$$
y(x)=y_0+\frac{x-x_0}{x_1-x_0}(y_1-y_0).
$$

At the midpoint the estimate is the average of the endpoints. For noisy measurements, a [polynomial least-squares fit](https://www.mathworks.com/help/matlab/ref/polyfit.html) can estimate a trend. Compare errors on independent measurements when judging predictions.

**Equation solving** finds values that satisfy every constraint. Check a [symbolic solution](https://www.mathworks.com/help/symbolic/sym.solve.html) by substituting it into the original equations and checking the domain, including any excluded denominators.

## Lecture 11 · Numerical calculus

For equally spaced points with spacing $h>0$,

| Estimate | Formula |
| --- | --- |
| Forward derivative | $(f_{i+1}-f_i)/h$ |
| Backward derivative | $(f_i-f_{i-1})/h$ |
| Central derivative | $(f_{i+1}-f_{i-1})/(2h)$ |
| Trapezoidal integral over $n$ intervals | $h[(f_0+f_n)/2+\sum_{i=1}^{n-1} f_i]$ |

The central estimate uses both neighbors. At the two endpoints only a one-sided estimate is available. See [gradient](https://www.mathworks.com/help/matlab/ref/gradient.html). A useful check is that a straight line has constant derivative and an exact trapezoidal integral in exact arithmetic.
