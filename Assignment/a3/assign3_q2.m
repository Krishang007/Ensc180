% ENSC 180 Assign_3
% Q2: Solution of systems of linear equations
% Krishang Sarkar,  16th March 2026

% The interior temperatures T1, T2, T3, T4 follow the rule:
% Each interior node temperature equals the average of its 4 neighbors.

% Equation Derivations 
%using the 

% T1 = (10 + 20 + T2 + T3) / 4
% 4T1 = 30 + T2 + T3
% 4T1 - T2 - T3 = 30

% T2 = (10 + 60 + T1 + T4) / 4
% 4T2 = 70 + T1 + T4
% -T1 + 4T2 - T4 = 70

% T3 = (20 + 20 + T1 + T4) / 4
% 4T3 = 40 + T1 + T4
% -T1 + 4T3 - T4 = 40

% T4 = (60 + 20 + T2 + T3) / 4
% 4T4 = 80 + T2 + T3
% -T2 - T3 + 4T4 = 80


%  Coefficient Matrix A and Vector b 

A = [ 4  -1  -1   0;
     -1   4   0  -1;
     -1   0   4  -1;
      0  -1  -1   4];
fprintf(" Coefficient Matrix A :\n")
disp(A)

b = [30; 70; 40; 80];
fprintf(" Coefficient Matrix b:\n")
disp( b)

% ---- Method 1: Matrix Inverse ----
T_inv = inv(A) * b;

fprintf('Method 1 (Matrix Inverse):\n');
fprintf('T1=%.4f, T2=%.4f, T3=%.4f, T4=%.4f\n', T_inv(1), T_inv(2), T_inv(3), T_inv(4));

% Error check
error_inv = A * T_inv - b;
fprintf('Error (A*T - b): ');
disp(error_inv')

% ---- Method 2: Left Division ----
T_div = A \ b;

fprintf('Method 2 (Left Division):\n');
fprintf('T1=%.4f, T2=%.4f, T3=%.4f, T4=%.4f\n', T_div(1), T_div(2), T_div(3), T_div(4));

% Error check
error_div = A * T_div - b;
fprintf('Error (A*T - b): ');
disp(error_div')