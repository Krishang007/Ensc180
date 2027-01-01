%%ENSC assignment -Q2:
%Question 2:Image Max Pooling(step 1)
%Krishang Sarkar, Feb 9th 2026


%maxpooling function 
%input parameters:2D Array 
%modifies:downsamples a the input 2D array according to the max pooling operation 
%         coverts to the the dataType:unit8
%returns output array: downsampled uint8 image array
function output = max_pool(inputArray)
%check if array is 2D
if ndims(inputArray) ~= 2
    error('Input must be a 2D array');
end
%else continue
[inputRows, inputCols] = size(inputArray);
%define pool size
poolSize = 2;
outRows = floor(inputRows / poolSize);
outCols = floor(inputCols / poolSize);
output = zeros(outRows, outCols);
%nessted forloop to iterate pool
%first loop iterates row
%second iterates column
%define rowIndex
rowIndex = 1;
for i = 1:poolSize:(outRows*poolSize - poolSize + 1)
    
    colIndex = 1;
    
    for j = 1:poolSize:(outCols*poolSize - poolSize + 1)
        
        block = inputArray(i:i+poolSize-1 , j:j+poolSize-1);
        output(rowIndex , colIndex) = max(block(:));
        
        colIndex = colIndex + 1;
    end
    
    rowIndex = rowIndex + 1;
end
output = uint8(output);
end