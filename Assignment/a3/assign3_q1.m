%ENSC 180 Assign_3:
%Q1:2D DCT and Quantization
%Krishang Sarkar, 16th March 2026

%function for dct with input paramter  as delta(quantization step size)
%to output 
function [nonZeroCount, mse] = assign3_q1(delta)
% 1) Load and display image [cite: 251, 252]
img = imread('barbara.pgm');
figure;
imshow(img);
title('Original Image');
img = double(img);

% 2) Get 8-point DCT matrix [cite: 253]
T = dct(eye(8));

% 3) Create reconstructed image matrix [cite: 254]
reconstructedImg = zeros(size(img));

% 4) Initialize non-zero counter [cite: 255]
nonZeroCount = 0;

% 5) Loop through 8x8 blocks [cite: 256]
[rows, cols] = size(img);
for r = 1:8:rows
    for c = 1:8:cols
        % Extract block
        block = img(r:r+7, c:c+7);
        
        % a) 2D DCT: Y2 = T * X * T' [cite: 212, 257]
        dctBlock = T * block * T';
        
        % b) Quantize & De-quantize [cite: 243, 244, 258]
        qidx = round(dctBlock / delta);
        dequantizedBlock = qidx * delta;
        
        % c) Count non-zeros [cite: 259]
        nonZeroCount = nonZeroCount + nnz(dequantizedBlock);
        
        % d) Inverse 2D DCT: X = T' * Y2 * T [cite: 216, 260]
        blockRec = T' * dequantizedBlock * T;
        reconstructedImg(r:r+7, c:c+7) = blockRec;
        
        % e) Display info for the FIRST block only [cite: 262, 263]
        if r == 1 && c == 1
            disp('Original Image Block:'), disp(block)
            disp('Original 2D DCT Coefficients:'), disp(dctBlock)
            disp('De-quantized 2D DCT Coefficients:'), disp(dequantizedBlock)
            disp('Reconstructed Block:'), disp(blockRec)
        end
    end
end

% 6) Display total non-zero count [cite: 269]
fprintf('Total non-zero coefficients: %d\n', nonZeroCount);

% 7) Clean up image: round and clamp to [0, 255] [cite: 270, 271]
reconstructedImg = round(reconstructedImg);
reconstructedImg(reconstructedImg > 255) = 255;
reconstructedImg(reconstructedImg < 0) = 0;

% 8) Calculate Mean Squared Error (MSE) [cite: 272, 273]
mse = sum(sum((img - reconstructedImg).^2)) / (rows * cols);
fprintf('Mean Squared Error: %.4f\n', mse);

% 9) Convert to uint8 and display [cite: 274, 275]
figure;
imshow(uint8(reconstructedImg));
title(['Reconstructed Image (Delta = ', num2str(delta), ')']);
end