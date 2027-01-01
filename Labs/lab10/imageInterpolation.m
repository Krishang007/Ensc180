% ENSC 180 Lab 10 - Step 1: Image Interpolation with Boundary Processing 
% Krishang Sarkar,  26th March 2026

function interpolatedImg = imageInterpolation(inputImg)
    % Convert input array to double for calculation precision
    inputImg = double(inputImg);
    
    % Get dimensions and initialize output array (double the size)
    [rows, cols] = size(inputImg);
    out = zeros(2*rows, 2*cols);
    
   
    out(1:2:end, 1:2:end) = inputImg; 
    
    % ---- Row interpolation ----
    % Fill missing columns (odd rows, even columns)
    for i = 1:2:2*rows
        for j = 2:2:2*cols-1
            out(i,j) = (out(i,j-1) + out(i,j+1)) / 2;
        end
        % Last column boundary handling (copy left neighbor)
        out(i, 2*cols) = out(i, 2*cols-1);
    end
    
    % ---- Column interpolation ----
    % Fill missing rows (ALL columns: 1 to 2*cols)
    for j = 1:2*cols
    
        for i = 2:2:2*rows-1 
            out(i,j) = (out(i-1,j) + out(i+1,j)) / 2;
        end
        % Last row boundary handling (copy above neighbor)
        out(2*rows, j) = out(2*rows-1, j);
    end
    
    
    interpolatedImg = uint8(out);
end