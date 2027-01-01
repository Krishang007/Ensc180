%% ENSC 180 - Assignment 3 - Q1
clear; close all; clc;

%% Parameters
deltas = [1 4 10 20 50 100];

%% Read image, display, convert to double
x_u8 = imread('barbara.pgm');
figure('Name','Original image');
imshow(x_u8);
title('Original image');

x = double(x_u8);
[rows, cols] = size(x);

if mod(rows,8) ~= 0 || mod(cols,8) ~= 0
    error('Image size must be a multiple of 8. Current size: %dx%d', rows, cols);
end

%% 8-point DCT matrix
T = dct(eye(8));

%% Storage for results
nnz_list = zeros(size(deltas));
mse_list = zeros(size(deltas));

%% Loop over quantization step sizes
for id = 1:numel(deltas)
    delta = deltas(id);

    % 3) reconstructed image buffer
    xrec = zeros(rows, cols);

    % 4) non-zero counter
    nnz_total = 0;

    firstBlockShown = false;

    % 5) double loop over 8x8 blocks
    for r = 1:8:rows
        for c = 1:8:cols

            % (a) original block
            X = x(r:r+7, c:c+7);

            % (a) 2D DCT: Y = T*X*T'
            Y = T * X * T';

            % (b) quantize + de-quantize
            qidx = round(Y / delta);
            Yrec = qidx * delta;

            % (c) count non-zeros in de-quantized coefficients
            nnz_total = nnz_total + nnz(Yrec);

            % (d) inverse 2D DCT: Xrec = T'*Yrec*T
            Xrec = T' * Yrec * T;

            % save reconstructed block
            xrec(r:r+7, c:c+7) = Xrec;

            % (e) show first block only
            if ~firstBlockShown
                fprintf('\n=== First 8x8 block debug (delta = %g) ===\n', delta);

                original_block = X
                dct_coeff_block = Y
                dequant_dct_coeff_block = Yrec
                reconstructed_block = Xrec

                firstBlockShown = true;
            end
        end
    end

    % 6) display total non-zeros
    fprintf('\nTotal non-zero de-quantized DCT coefficients (delta = %g): %d\n', delta, nnz_total);

    % 7) cleanup reconstructed image into integers in [0,255]
    xrec = round(xrec);
    xrec(xrec > 255) = 255;
    xrec(xrec < 0)   = 0;

    % 8) MSE
    mse = sum(sum((x - xrec).^2)) / rows / cols;
    fprintf('MSE (delta = %g): %.6f\n', delta, mse);

    % 9) display reconstructed image
    xrec_u8 = uint8(xrec);
    figure('Name', sprintf('Reconstructed (delta=%g)', delta));
    imshow(xrec_u8);
    title(sprintf('Reconstructed (\\Delta=%g), nnz=%d, MSE=%.4f', delta, nnz_total, mse));

    % save results
    nnz_list(id) = nnz_total;
    mse_list(id) = mse;
end

%% Results table
Results = table(deltas(:), nnz_list(:), mse_list(:), ...
    'VariableNames', {'Delta', 'NumNonzeros', 'MSE'});
Results

%% Fig 1: step size vs #non-zeros
figure('Name','Fig 1: Non-zeros vs Step size');
plot(deltas, nnz_list, '-o', 'LineWidth', 1.5, 'MarkerSize', 6);
grid on;
xlabel('Quantization step size \Delta');
ylabel('Number of non-zero DCT coefficients');
title('Non-zero coefficients after quantization');

%% Fig 2: step size vs MSE
figure('Name','Fig 2: MSE vs Step size');
plot(deltas, mse_list, '-o', 'LineWidth', 1.5, 'MarkerSize', 6);
grid on;
xlabel('Quantization step size \Delta');
ylabel('Mean Squared Error (MSE)');
title('Reconstruction error vs quantization step size');