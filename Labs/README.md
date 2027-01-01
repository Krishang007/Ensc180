# MATLAB lab guide

## Arrays, graphics and data

| Lab task | Concept | Reference |
| --- | --- | --- |
| 1 Q1 · [Mean and variance](lab1/Q1.m) | Squared deviations measure spread around the mean. | Lecture 1, vector operations |
| 1 Q2 · [Matrix indexing](lab1/q2.m) | Linear indexing traverses columns, so the first six elements of a 6 × 6 matrix form its first column. | Lecture 1, matrices |
| 1 Q3 · [Cosine basis](lab1/q3.m) | Multiplying an orthonormal transform by its transpose gives the identity. | Lab 1 Q3 · [dct](https://www.mathworks.com/help/signal/ref/dct.html) |
| 2 Q1 · [Vectorization](lab2/lab2_Q1.m) | Indexed assignment squares entries with even row and column indices in one operation. Compare timings with the loop. | Lecture 2 · [tic](https://www.mathworks.com/help/matlab/ref/tic.html) |
| 2 Q2 · [Channel statistics](lab2/getimgstat.m) and [image comparison](lab2/lab2_Q2.m) | Each RGB plane has its own mean, minimum and maximum. Inputs are `office1.jpg` and `office6.jpg`. | Lecture 2, functions · [max](https://www.mathworks.com/help/matlab/ref/double.max.html) |
| 3 Q1 · [Pixel counts](lab3/Lab3_Q1.m) | Counting intensity values in `circles.png` links array entries to visible regions. | Lab 3 Q1, image analysis |
| 3 Q2 · [Shifted curves](lab3/Lab3_Q2.m) | Adding one to every sample shifts a curve vertically without changing its shape. | Lecture 3 · [plot](https://www.mathworks.com/help/matlab/ref/plot.html) |
| 4 Q1 · [Character arrays](lab4/stringOperation.m) | Filtering letters before changing case determines which letters occupy even positions. | Lecture 4 · [isletter](https://www.mathworks.com/help/matlab/ref/isletter.html) |
| 4 Q2 · [Text files](lab4/lab4_q2.m) | Decimal formatting determines how closely the values read back match the originals. | Lecture 4 · [fprintf](https://www.mathworks.com/help/matlab/ref/fprintf.html) |
| 4 Q3 · [Binary files](lab4/lab4_q3.m) | Reading the stored precision and dimensions correctly restores the array. | Lecture 4 · [fread](https://www.mathworks.com/help/matlab/ref/fread.html) |

## Probability and estimation

| Lab task | Concept | Reference |
| --- | --- | --- |
| 5 · [Trials](lab5/bernoulliTrial.m), [binomial model](lab5/bino_pk.m) and [comparison](lab5/lab5.m) | Repeated trials estimate how often exactly k successes occur. The binomial formula gives the theoretical probability. | Lecture 6 · [nchoosek](https://www.mathworks.com/help/matlab/ref/nchoosek.html) |
| 6 · [Factorial growth](lab6/lab6.m) | A log scale makes the smaller values of n! visible alongside the largest. | Lecture 5 · [factorial](https://www.mathworks.com/help/matlab/ref/factorial.html) |
| 7 Q1 · [Exam distribution](LAB7/lab7_Q1.m) | Multiplying each interval probability by class size converts a normal model into expected counts. | Lecture 6 · [normcdf](https://www.mathworks.com/help/stats/normcdf.html) |
| 7 Q2 · [Least squares](LAB7/Lab7_Q2.m) | When observations do not lie on one line, least squares minimizes the sum of squared residuals. | Lecture 7 · [mldivide](https://www.mathworks.com/help/matlab/ref/double.mldivide.html) |

## Signals and images

| Lab task | Concept | Reference |
| --- | --- | --- |
| 8 · [Audio thresholding](lab8/lab8_threshold.m) | Removing small samples in time and small cosine coefficients changes different features of MATLAB’s `handel.mat` recording. Mean absolute error compares the reconstructions. | Lab 8 · [dct](https://www.mathworks.com/help/signal/ref/dct.html) |
| 9 · [DFT denoising](lab9/lab9.m) and [threshold comparison](lab9/lab9script.m) | Removing weak frequency components can suppress noise. Too high a threshold also removes signal components. | Lecture 8 · [fft](https://www.mathworks.com/help/matlab/ref/fft.html) |
| 10 · [Interpolation](lab10/imageInterpolation.m) and [repeated enlargement](lab10/lab10_script.m) | Interior pixels average neighbors. The last row and column copy the closest available values. The example uses `finger.pgm`. | Lecture 9 · [interp2](https://www.mathworks.com/help/matlab/ref/interp2.html) |

## Later course topics

Only handouts were available for Labs 11 and 12. Lab 11 connects symbolic equations, integration and derivatives to Lecture 10 and Lecture 11. Lab 12 compares forward and backward differences with MATLAB’s [gradient](https://www.mathworks.com/help/matlab/ref/gradient.html). At an endpoint, only one neighboring sample is available.
