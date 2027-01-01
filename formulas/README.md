# ENSC 180 · Formula sheet

[Statistics](#statistics) · [Probability](#probability) · [Linear systems](#linear-systems) · [Transforms](#transforms) · [Curve fitting](#curve-fitting) · [Calculus](#calculus)

## Statistics

**Lectures 1–4**

For $N$ real observations, let $S=\sum_i(x_i-\bar{x})^2$. The error formulas compare observations $x$ with predictions $y$.

| Quantity | Formula | MATLAB |
| --- | --- | --- |
| Mean | $\bar{x}=\frac{1}{N}\sum_i x_i$ | `mean(x)` |
| Population variance | $S/N$ | `var(x,1)` |
| Sample variance for $N>1$ | $S/(N-1)$ | `var(x,0)` |
| Mean absolute error | $\frac{1}{N}\sum_i \lvert x_i-y_i\rvert$ | `mean(abs(x(:)-y(:)))` |
| Mean squared error for real data | $\frac{1}{N}\sum_i (x_i-y_i)^2$ | `mean((x(:)-y(:)).^2)` |

A constant offset changes the mean and leaves variance unchanged. Multiplying every value by $a$ scales the variance by $a^2$.

MATLAB stores columns consecutively. In an array with $m$ rows, entry $(i,j)$ has linear index $i+(j-1)m$. A raw $m\times n$ array of real doubles occupies $8mn$ bytes without a header.

MATLAB · [fread](https://www.mathworks.com/help/matlab/ref/fread.html)

## Probability

**Lectures 5–6**

Choose $k$ items from $n$ distinct objects. Without replacement, $0\le k\le n$.

| Selection | Count |
| --- | --- |
| Ordered, repeats allowed | $n^k$ |
| Ordered, no repeats | $n!/(n-k)!$ |
| Unordered, no repeats | $\binom{n}{k}=n!/[k!(n-k)!]$ |
| Unordered, repeats allowed, $n\ge 1$ | $\binom{n+k-1}{k}$ |


| Probability rule | Formula |
| --- | --- |
| Complement | $P(A^c)=1-P(A)$ |
| Union | $P(A\cup B)=P(A)+P(B)-P(A\cap B)$ |
| Conditional, $P(B)>0$ | $P(A\mid B)=P(A\cap B)/P(B)$ |
| Independent events | $P(A\cap B)=P(A)P(B)$ |

**Binomial model.** For $n$ independent trials with the same success probability $p$,

$$
P(X=k)=\binom{n}{k}p^k(1-p)^{n-k},\qquad E[X]=np,\qquad \mathrm{Var}(X)=np(1-p).
$$

**Normal distribution.** For $\sigma>0$, set $z_x=(x-\mu)/\sigma$. With $\Phi$ the standard normal cumulative distribution function,

$$
P(a\le X\le b)=\Phi(z_b)-\Phi(z_a).
$$

MATLAB · [nchoosek](https://www.mathworks.com/help/matlab/ref/nchoosek.html) · [normcdf](https://www.mathworks.com/help/stats/normcdf.html)

## Linear systems

**Lecture 7**

| Goal | Formula for real data | MATLAB |
| --- | --- | --- |
| Solve a nonsingular system | $Ax=b$ | `x = A\b` |
| Fit an overdetermined system | Minimize $\lVert b-Ax\rVert_2^2$ | `x = A\b` |
| Compute the residual | $r=b-Ax$ | `r = b-A*x` |
| Check least squares | $A^Tr=0$ up to rounding | `A'*r` |

A small residual can coexist with a large solution error if the matrix is ill-conditioned.

MATLAB · [mldivide](https://www.mathworks.com/help/matlab/ref/double.mldivide.html)

## Transforms

**Lecture 8**

For $z=a+ib$, the magnitude is $\sqrt{a^2+b^2}$ and the phase is $\operatorname{atan2}(b,a)$ for nonzero $z$. The discrete Fourier transform is

$$
X_k=\sum_{n=0}^{N-1}x_n e^{-2\pi i kn/N}.
$$

At sample rate $f_s$, adjacent bins are $f_s/N$ Hz apart. Bin zero is MATLAB element 1.

**Cosine transform.** For a square image block $B$ and orthonormal transform matrix $T$,

| Operation | Formula |
| --- | --- |
| Forward transform | $C=TBT^T$ |
| Inverse transform | $B=T^TCT$ |
| Quantization with step $\Delta>0$ | $\hat{c}=\Delta\operatorname{round}(c/\Delta)$ |
| Rounding error | $\lvert c-\hat{c}\rvert\le\Delta/2$ |

MATLAB · [fft](https://www.mathworks.com/help/matlab/ref/fft.html) · [dct](https://www.mathworks.com/help/signal/ref/dct.html)

## Curve fitting

**Lectures 9–10**

**Interpolation** estimates a value between two known points with distinct horizontal coordinates.

$$
y(x)=y_0+\frac{x-x_0}{x_1-x_0}(y_1-y_0).
$$

At the midpoint, the estimate is the average of the endpoints.

| Task | MATLAB | Check |
| --- | --- | --- |
| Fit a polynomial of degree $d$ | `p = polyfit(x,y,d)` | Compare predictions with independent observations. |
| Evaluate the curve | `polyval(p,xq)` | Coefficients run from highest power to constant. |
| Find symbolic roots | `solve(eqn,x)` | Substitute each root into the original equation and check the domain. |

MATLAB · [polyfit](https://www.mathworks.com/help/matlab/ref/polyfit.html) · [solve](https://www.mathworks.com/help/symbolic/sym.solve.html)

## Calculus

**Lecture 11**

Use equally spaced samples with spacing $h>0$.

| Estimate | Formula |
| --- | --- |
| Forward derivative | $(f_{i+1}-f_i)/h$ |
| Backward derivative | $(f_i-f_{i-1})/h$ |
| Central derivative | $(f_{i+1}-f_{i-1})/(2h)$ |
| Trapezoidal integral over $n$ intervals | $h[(f_0+f_n)/2+\sum_{i=1}^{n-1} f_i]$ |

Use one-sided differences at endpoints and central differences in the interior. The trapezoidal rule integrates a straight line exactly.

MATLAB · [gradient](https://www.mathworks.com/help/matlab/ref/gradient.html)
