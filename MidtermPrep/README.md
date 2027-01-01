# MATLAB practice

## Concepts by exercise

| Exercise | What to compare | Reference |
| --- | --- | --- |
| [Array practice](lecture1Prac.m) | Indexing a row, a column or a single entry produces different shapes. | Lecture 1, MATLAB arrays |
| [Loops and indexing](lec2.m) | Compare the time needed to process the same array by two methods. | Lecture 2 · [tic](https://www.mathworks.com/help/matlab/ref/tic.html) |
| [Trigonometric plots](lec3.m) | Compare the period of sin(x) with sin(2x) and the reflection in −sin(x/2). | Lecture 3 · [plot](https://www.mathworks.com/help/matlab/ref/plot.html) |
| [Combinatorics](combinitorics.m) | Decide whether rearranging a selection changes the outcome. | Lecture 5 · [nchoosek](https://www.mathworks.com/help/matlab/ref/nchoosek.html) |

## Mixed practice

Each set combines several lecture topics. Some files contain exercises with space for a solution.

- [Set 1](practiseSet1.m) connects summary statistics with text output. Lecture 4 · [fprintf](https://www.mathworks.com/help/matlab/ref/fprintf.html)
- [Set 2](practiceset2.m) explores how the same binary values can form a vector or matrix. Lecture 4 · [fread](https://www.mathworks.com/help/matlab/ref/fread.html)
- [Set 3](practiceSet3.m) separates a temperature file’s header from its numeric readings. Lecture 4, text file operations.
- [Set 4](practiceSet4.m) revisits mean and variance. Lecture 6, descriptive statistics.

For a population of $N$ values, the variance is the sum of squared deviations from the population mean divided by $N$. The usual sample estimate divides by $N-1$ because the mean is estimated from the same observations.
