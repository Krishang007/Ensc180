%ENSC 180 Assign_3:script:
%Q1:2D DCT and Quantization
%Krishang Sarkar, 16th March 2026
%function for dct with input paramter  as delta(quantization step size)
% Script to run assign3_q1 for different quantization step sizes

% Values required: 1 10, 20, 50, 100
delta_vals = [1 10 20 50 100];
nonzeros = zeros(size(delta_vals));
mse_vals = zeros(size(delta_vals));

% Loop to run the function for each delta
for i = 1:length(delta_vals)
    [nonzeros(i), mse_vals(i)] = assign3_q1(delta_vals(i));
end

% Fig 1: Step Size vs. Number of Non-zero Coefficients
figure(1);
plot(delta_vals, nonzeros, '-ro', 'LineWidth', 1.5);
xlabel('Quantization Step Size (\Delta)');
ylabel('Number of Non-zero Coefficients');
title('Figure 1: Impact of Quantization on Data Sparsity');
grid on;

% Fig 2: Step Size vs. MSE
figure(2);
plot(delta_vals, mse_vals, '-bo', 'LineWidth', 1.5);
xlabel('Quantization Step Size (\Delta)');
ylabel('Mean Squared Error (MSE)');
title('Figure 2: Impact of Quantization on Image Quality');
grid on;