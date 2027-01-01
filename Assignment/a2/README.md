# Assignment 2 · Counting and probability

## Q1 · When does order matter?

The [counting script](assign2_Q1.m) compares ordered arrangements with unordered selections. Each set of $k$ distinct objects has $k!$ orderings, so $P(n,k)=k!C(n,k)$.

**References** · Lecture 5, Combinatorics · [factorial](https://www.mathworks.com/help/matlab/ref/factorial.html) · [nchoosek](https://www.mathworks.com/help/matlab/ref/nchoosek.html)

## Q2 · What counts as a lottery match?

The [lottery model](assign2_q2.m) treats every six-number ticket as equally likely. Exactly five matches require five of the six winning numbers and one of the other 43. That gives $6 × 43 = 258$ tickets out of 13,983,816 possible tickets.

**References** · Assignment 2 Q2, Probability in Lottery · [nchoosek](https://www.mathworks.com/help/matlab/ref/nchoosek.html)

## Q3 · How closely do grades follow a normal distribution?

The [grade comparison](assign2_Q3.m) counts scores within one, two and three standard deviations of the mean. Subtracting the normal CDF at each interval’s endpoints gives the model probability. Absolute differences show which intervals the model describes well.

**References** · Lecture 6, Probability and Statistics · [normcdf](https://www.mathworks.com/help/stats/normcdf.html)
