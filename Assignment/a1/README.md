# Assignment 1 · Unit conversion and image pooling

## Q1 · What changes when speed changes units?

The [conversion script](asssign1_Q1.m) maps 15 speeds from miles per hour to feet per second. Multiplying by metres per mile and feet per metre, then dividing by seconds per hour, cancels every unit except feet and seconds. A useful check is that zero maps to zero and doubling speed doubles the result.

The second part writes the same values as text and binary data. Text precision depends on the format string. Reading binary data requires knowing the stored type and array shape.

**References** · Lecture 4, Strings and File I/O · [fprintf](https://www.mathworks.com/help/matlab/ref/fprintf.html) · [fread](https://www.mathworks.com/help/matlab/ref/fread.html)

## Q2 · What does a smaller image retain?

[Max pooling](max_pool.m) keeps the brightest pixel in each nonoverlapping 2 × 2 block. In a block containing 1, 2, 3 and 9, the output is 9. The other values and the location of the maximum disappear.

[Image processing](imageProcessing.m) repeats the operation twice. For dimensions divisible by four, each final pixel summarizes a 4 × 4 region. The course examples use local copies of `barbara.pgm` and `cameraman.pgm`.

**References** · Assignment 1 Q2, Image Max Pooling · Lecture 2, loops and functions · [max](https://www.mathworks.com/help/matlab/ref/double.max.html)
