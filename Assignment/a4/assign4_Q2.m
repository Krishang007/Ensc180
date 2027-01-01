%%ENSC 180 Assigment 4:
%Q2 – Solving Nonlinear Systems Symbolically
%Krishang Sarkar, April 6th  2026
clear all
close all
clc
syms x y%declare symbolic variables which treats the expression as mathamatical symbols

%symbolic equatoions 
eq1 = (x+2)^2 + y^2 == 30;%these are implicit equations
eq2 = x + 4*y + 2*y^2 == 5;

%symbolically sollve the system of equations 
sol = solve([eq1, eq2], [x, y]);
sol.x;
sol.y;
%conver symbolic values to numeric
x_num = double(sol.x)
y_num = double(sol.y)

% Verify - substitute back into LHS
for i = 1:length(x_num)
    lhs1 = (sol.x(i)+2)^2 + sol.y(i)^2;
    double(lhs1)
    lhs2 = sol.x(i) + 4*sol.y(i) + 2*sol.y(i)^2;
    double(lhs2)
end

% Plot the solutuions and equations 
%from x -8 to 8 and y -8 to 8
figure; hold on;
fimplicit(eq1, [-8 8 -8 8], 'b-');
fimplicit(eq2, [-8 8 -8 8], 'r--');
stem(x_num, y_num, 'filled');