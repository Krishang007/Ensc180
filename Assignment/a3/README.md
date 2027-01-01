# Assignment 3 · Image compression and linear systems

## Q1 · What does quantization cost?

The [image transform](assign3_q1.m) divides `barbara.pgm` into 8 × 8 blocks and applies the discrete cosine transform along both dimensions. Rounding each coefficient to a multiple of the step size makes small coefficients vanish.

The [comparison script](a3_q1Scirpt.m) tests steps of 1, 10, 20, 50 and 100. The nonzero count indicates how sparse the representation is. Mean squared error measures the change in reconstructed pixels. A low count alone cannot tell us the file size or image quality.

**References** · Assignment 3 Q1, 2D DCT and Quantization · [dct](https://www.mathworks.com/help/signal/ref/dct.html)

## Q2 · How can we check four unknown temperatures?

The [linear system](assign3_q2.m) expresses the four temperature constraints as $AT=b$. The script compares explicit inversion with MATLAB left division. Substituting either result into $AT-b$ gives a residual for each equation. A residual near zero means that equation is satisfied to numerical precision.

**References** · Lecture 7, Linear Algebra and Systems of Linear Equations · [mldivide](https://www.mathworks.com/help/matlab/ref/double.mldivide.html)
