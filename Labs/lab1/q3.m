%part1
T2 = dct(eye(2))
%part2
T2 * T2'
%part3
X2 = ones(2)
%part4
T2 * X2 * T2'
%part5
T4 = dct(eye(4));

%part6
T4 * T4'
%part7
X4=[1 2 3 4;1 2 3 4;1 2 3 4;1 2 3 4]
%part8
T4 * X4 * T4'
%part9
sum(T4,2)
%part10
%the first row matrix is symmetric since all the values 
%are the same and positive.In contrast the other row 
% have a mix of both povitive and negative values and show symmetry 
% around the center of the row,due to this values the cancel out 
%this is why the sum of row 2 to 4 are close zero

