%ENSC 180 Assign_2:
%Q1:Combination and permutation:
%   Script to compute the p and c of n and k 
%   and store it a table 
%Krishang Sarkar, 2nd March 2026
clear;
clc;
nRange = 2:5;

% Total number of (n,k) pairs
N = sum((2:5) + 1);

% Preallocate arrays
n_vals = zeros(N,1);
k_vals = zeros(N,1);
C_vals = zeros(N,1);
P_vals = zeros(N,1);

%loop counter  counter
idx = 1;
% permutation function
p = @(n,k) prod((n-k+1):n); 

for n = nRange
    for k = 0:n
        
        n_vals(idx) = n;
        k_vals(idx) = k;
        
        % Combination
        C_vals(idx) = nchoosek(n,k);
        % Permutation 
        P_vals(idx) = p(n,k);

        idx = idx + 1;
    end
end

% Create table
T = table(n_vals, k_vals, C_vals, P_vals,'VariableNames', {'n','k','Combination','Permutation'});

disp(T)

