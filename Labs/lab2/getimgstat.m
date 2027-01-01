%ENSC getimgstat lab2_part1:
%using fucntions and modular code development 
% to understand the use of multdimesional arrays 
% and functions.
%Krishang Sarkar, January 15 2025


function imgstat = getimgstat(img)
    % GETIMGSTAT: Computes statistics for each color channel of an RGB image.
    % Input: img (M x N x 3 uint8 array)
    % Output: imgstat (3 x 3 matrix)
    % Row 1: Red, Row 2: Green, Row 3: Blue
    % Col 1: Mean, Col 2: Max, Col 3: Min

    % Pre-allocate the 3x3 output matrix (Lecture 2, Slide 15 technique)
    imgstat = zeros(3, 3);

    % Loop through the 3 color channels (Red=1, Green=2, Blue=3)
    for c = 1:3
        % Extract the specific channel
        channel_data = double(img(:,:,c)); 
        
        % Calculate stats for the current channel
        % Use 'all' to ensure it looks at every pixel in the 2D slice
        imgstat(c, 1) = mean(channel_data, 'all'); 
        imgstat(c, 2) = max(channel_data, [], 'all');
        imgstat(c, 3) = min(channel_data, [], 'all');
    end
end