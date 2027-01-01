%ENSC lab 3-Q1:
%Inage analysis for circles.
%Krishang Sarkar, January 22 2026

%step1
% Read the input image
imgcirlce = imread('circles.png');
%get size
[height, width, ~] = size(imgcirlce);
%display the image in a figure called firgure1
figure;
imshow(imgcirlce);
%step 2
%observation recorded in the report:
%Observation of the pixel indices of this Image,is 255 in places 
%where white is used to fill the image,Index number is 0 in areas
% with black and 128 for gray.

%step3
%using for loop count the number of positions in the image 
%with pixel indixes for black(0),gray(128)and white(255)

%declare and intitialize loop counter variables 
blackCount = 0;
grayCount = 0;
whiteCount = 0;
%Nested loops to scan the matrix 
for r = 1:height
    for c = 1:width
        % Extract the pixel value from the first channel (Red)
        pixelVal = imgcirlce(r, c, 1);
        
        % Use if-elseif logic (Lecture 3, Slides 14-19)
        if pixelVal == 0
            blackCount = blackCount + 1;
        elseif pixelVal == 128
            grayCount = grayCount + 1;
        elseif pixelVal == 255
            whiteCount = whiteCount + 1;
        end
    end
end
%diplay stats reicied form the iteration
% Display the counts of each color
blackCount
grayCount
whiteCount

%step4
%declare new array with the same size as the image 
% Initialize a new array to store the processed image
%fill up all the position in the array with vlaue 128 with 
%ones function.finad all position in the circle img with pix index eqauling
%255 and set the co-located position in the original image with index 255
%without for loop
%default type double in constast to uint8

% Create newimg1: Gray background (128) and White circles (255)
newimg1 = ones(height, width) * 128; 
newimg1(imgcirlce(:,:,1) == 255) = 255; 

figure;
imshow(newimg1, [0, 255]); % Scale for double type
title('Step 4: Gray and White');

%step 5
% Create newimg2: Gray background (128) and Black circles (0)
newimg2 = ones(height, width) * 128; 
newimg2(imgcirlce(:,:,1) == 0) = 0; 

figure;
imshow(newimg2, [0, 255]); % Scale for double type
title('Step 5: Gray and Black');

%step 6 
figure; 
t = tiledlayout('flow'); 
title(t, 'ENSC 180 Lab 3: Original vs Processed Images');

% Tile 1: Original Image
nexttile;
imshow(imgcirlce);
title('Original');

% Tile 2: Step 4 Result
nexttile;
imshow(newimg1, [0, 255]);
title('Step 4: White Circles');

% Tile 3: Step 5 Result
nexttile;
imshow(newimg2, [0, 255]);
title('Step 5: Black Circles');

