% ENSC 180 Lab 10 - Step 2: Verification and Recursive Upsampling
% Krishang Sarkar,  26th March 2026

% 1. Load and display original image
originalImage = imread('finger.pgm');
figure(1);
imshow(originalImage);
title('Original Image');
disp('Original image size:');
disp(size(originalImage));

disp('Last 2x2 block of original image:');
disp(originalImage(end-1:end, end-1:end));

% 2. First Upsampling (Scale 2x)
% Ensure this matches the function name from Step 1
upsampledImage = imageInterpolation(originalImage); 

figure(2); 
imshow(upsampledImage);
title('First Upsampling (2x)');

fprintf('Size of 2x Image: %d x %d\n', size(upsampledImage, 1), size(upsampledImage, 2));
disp('Last 4x4 block of 2x image:');
disp(upsampledImage(end-3:end, end-3:end));

% Save the intermediate result
imwrite(upsampledImage, 'finger2.pgm');

% 3. Second Upsampling (Scale 4x total)
upsampledImage2 = imageInterpolation(upsampledImage);

figure(3); 
imshow(upsampledImage2);
title('Second Upsampling (4x)');
imwrite(upsampledImage2, 'finger4.pgm');
fprintf('Size of 4x Image: %d x %d\n', size(upsampledImage2, 1), size(upsampledImage2, 2));
disp('Last 8x8 block of 4x image:');
disp(upsampledImage2(end-7:end, end-7:end));

