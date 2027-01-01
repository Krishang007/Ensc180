%%ENSC assignment -Q2:
%Question 2:Image Processing (step 2 and 3)
%Krishang Sarkar, Feb 9th 2026

%define function 
% Description:
%   This function reads a grayscale PGM image and performs two stages of
%   2x2 max pooling downsampling using the max_pool() function.
%   The function displays the original and downsampled images, prints
%   selected pixel blocks, and saves the generated images.
%
% Input:
%   imageName (string)
%       Name of the input PGM image file (e.g., 'barbara.pgm')
function imageProcessing(imageName)
% Step 2: Read Image
img = imread(imageName);
% convert to grayscale if RGB
if ndims(img) == 3
    img = rgb2gray(img);
end
% display first 8x8 block
disp(['First 8x8 block of original image: ', imageName]);
disp(img(1:8,1:8));

% apply max pooling
pooledImg = max_pool(img);

% display first 4x4 block
disp('First 4x4 block after first pooling:');
disp(pooledImg(1:4,1:4));

% save first pooled image
[~,name,~] = fileparts(imageName);
imwrite(uint8(pooledImg), [name '1.pgm']);

% second pooling
pooledImg2 = max_pool(pooledImg);

% display first 2x2 block
disp('First 2x2 block after second pooling:');
disp(pooledImg2(1:2,1:2));

% save second pooled image
imwrite(uint8(pooledImg2), [name '2.pgm']);

% Step 3: Display results
figure;
subplot(1,3,1); imshow(img); title('Original Image');
subplot(1,3,2); imshow(pooledImg); title('First Max Pool');
subplot(1,3,3); imshow(pooledImg2); title('Second Max Pool');
end