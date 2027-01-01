%ENSC lab 5:
%Bernoulli trials and Combinatorics
%Krishang Sarkar, January 29 2026

%bernoulli trial function  simulate Bernoulli trials and compare with theoretical distribution
    % 
%Function with 3 parameters
% M:the number of experiments
% N=number of Bernoulli trials
%p=success probability 
function probability = bernoulliTrial(M, N, p)
    % Calculate the probability of getting k successes in N trials
    k = 0:N; % Possible number of successes
    %Reset random number generator for reproducibility
  
    rng('default');
    %using random function generate matrix of the product of N*M
    randomMatrix = rand(M, N); % Generate M rows of N Bernoulli trials

    bernoulliMatrix=randomMatrix<p;

    probability = nchoosek(N, k) .* (p.^k) .* ((1-p).^(N-k));
end