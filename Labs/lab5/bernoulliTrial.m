%ENSC lab 5_s:
%Bernoulli trials and Combinatorics
%Krishang Sarkar, feb 6th 2026
%bernoulli trial function  simulate Bernoulli trials and compare with theoretical distribution
% the main function for lab 5:step1,2,4
    % 
%Function with 3 parameters
% M:the number of experiments
% N=number of Bernoulli trials
%p=success probability 
function  bernoulliTrial(M, N, p)
    % Calculate the probability of getting k successes in N trials
    k_vals = 0:N; % Possible number of successes
    %Reset random number generator for reproducibility
  
    rng('default');
    %using random function generate matrix of the product of N*M
    %each column includes the result  (0or1) of N Bernoulli trials
    %there are M columns (experiments)
    randomMatrix = rand(N, M); 
    
    bernoulliMatrix = randomMatrix < p;
    % STEP 2 — Count successes per experiment
    % sum of each column of the bernouliMatrix put the values in a 1d vector
    successes = sum(bernoulliMatrix, 1);
    
    % DEBUG: Removed the random 'r' that was here
    
    % successes is now a 1×M vector containing k for each experiment
    
    % Create bin edges for histogram
    % Bin edges should be at -0.5, 0.5, 1.5, ..., N+0.5
    % This ensures each integer k is in the middle of two edges
    bin_edges = -0.5 : 1 : N + 0.5;
    
    % Create histogram figure
    figure('Position', [100 100 800 600]);
    h = histogram(successes, bin_edges);
    
    % Add labels and title
    xlabel('Number of Successes (k)');
    ylabel('Frequency');
    title(sprintf('Histogram of Bernoulli Trials (M=%d, N=%d, p=%.2f)', ...
        M, N, p));
    grid on;
    
    % Calculate estimated probabilities
    % h.Values contains the frequency for each bin
    estimated_frequencies = h.Values;
    
    % Divide by number of experiments(M) to get probabilities
    estimated_prob = estimated_frequencies / M;
    
    % Display estimated probabilities
    fprintf('\n ESTIMATED PROBABILITIES =\n');
    fprintf('k\tP(k) estimated\n');
    for k = 0:N
        fprintf('%d\t%.6f\n', k, estimated_prob(k+1));
    end 
    %step 3
    %call bino_pk(N,p) function 
    theoretical_pk = bino_pk(N, p)
    
    % Calculate the average absolute error between all the estimated P(k)'s and the theoretical P(k)'s,
    % using the abs( ) function 
    avg_abs_error = mean(abs(estimated_prob - theoretical_pk))
    
    %  STEP 4: 
    figure;
    bar(0:N, [estimated_prob; theoretical_pk]');
    title(sprintf('Comparison (M=%d, N=%d, p=%.2f)', M, N, p));
    xlabel('Number of Successes (k)');
    ylabel('Probability P(k)');
    legend('Estimated', 'Theoretical');
    set(gca, 'XTick', 0:N);
    
end