%%ENSC 180 Lab 7 Q2:
%Linear Algebra:Least Square Solution
                
%Krishang Sarkar, MARCH 5th 2026
%step1:sample pairs (x(i), y(i)), i = 1, …, 10.
rng("default");
x = 1 : 10;
y = 1.9 * x + 1 + randn(1, 10);
%step2: Use the scatter( ) function to plot the samples.
figure;
scatter(x, y, 'filled');
xlabel('x values');
ylabel('y values');
title('Scatter Plot of Sample Pairs');
grid on;
% 3) Find the least square solution using the left division method
% Construct the Design Matrix A: Column 1 is x, Column 2 is all 1s
% A must be N x 2 to match the matrix form [x(i) 1] [cite: 2, 7]
A = [x', ones(length(x), 1)];

% Solve the overdetermined system Ac = y using left division (\)
% Matlab uses the Least Squares approach for non-square matrices [cite: 2, 7]
sol = A \ y';%left devison to solve 

% Assign optimal parameters
a = sol(1);
b = sol(2);

% 4) Plot the straight line a * x + b in the same figure
y_fit = a * x + b;
plot(x, y_fit, 'r-', 'LineWidth', 2);
% Labeling and reporting
figure
scatter(x, y, 'filled')
hold on

y_fit = a * x + b;
plot(x, y_fit, 'r-', 'LineWidth', 2)

xlabel('x')
ylabel('y')
title(['Least Square Fit: y = ', num2str(a), 'x + ', num2str(b)])
legend('Sample Data','Least Square Line')
grid on
% Report solution of a and b to the command window 
fprintf('The optimal parameters are:\n');
fprintf('a = %.4f\n', a);
fprintf('b = %.4f\n', b);



