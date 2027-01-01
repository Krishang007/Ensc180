%%Question 2 Lab:1
%generates a 6x6 matrix for matrix B
B=magic(6);
%part 1
c =B(:)
coulumnSum = sum(c)
%part 2
row=B(1:6)
rowSum=sum(row)

%k = 1, 2, 3, 4, 5, 6;
%B(k, k);
%part 3
d=diag(B)
diagSum=sum(d)

%part 4
antidiag=fliplr(B)%diagnol of the matrix from the opposite side
antidiagSum = sum(diag(antidiag))

%part 5
%logical array to find entries less than 5
e=(B<5)

%part 6
%logical array to find entries greater than 20
f = (B > 20)

%part7
%entries of B that meet the conditions in 5) or 6) above to be 100
B(e | f) = 100