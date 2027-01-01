%Question:1 Lab:1
%declare array for VectorA
A=[17,5,2,1,4,3,2,1,0,7,7,6];
%computation for calculating the mean 
%and variance 
sumA=sum(A)
n=length(A)
meanA = sumA / n
%Variance
varianceA = sum((A - meanA).^2) / n
