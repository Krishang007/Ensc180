%ENSC lab 4-Q3:
%Binary  File Operations
%Krishang Sarkar, January 29 2026

%step1
%create a 2x4 array
randomNum = randn(2,4);
disp(randomNum)

%step3
%create a binary file
% Write the randomNum array to the binary file
% Open the binary file for writin
% Close the binary file after writing
fileID = fopen('randomNumbers.bin', 'wb');
fwrite(fileID, randomNum, 'double');
fclose(fileID);

%step3
%diplay file contet using type
% Display the contents of the binary file
type('randomNumbers.bin');
%step4
% Read the binary file back into a new array
fileID = fopen('randomNumbers.bin', 'rb');
readNum = fread(fileID, [2, 4], 'double');
fclose(fileID);
% Display the readNum array to verify the contents
disp(readNum)
%Calculate the error between the original array and the array read from the binary file
error = randomNum - readNum;
disp('Error between original and read arrays:');
disp(error)

