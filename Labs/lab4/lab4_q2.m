%ENSC lab 4-Q2:
%Text File Operations
%Krishang Sarkar, January 29 2026

%step1
%random 1x4 array
randomArray = randn(1, 4);
%display randomArray
disp(randomArray)

%step2
%create a text file
fileID = fopen('randomArray.txt', 'w');
fprintf(fileID, '%8.2f ', randomArray);
fclose(fileID);

%step3
%diplay file contet using type
type('randomArray.txt');

%step4
%Use fopen( ) to open the text file to read. Use fgets( ) to read one line from the file, and use
%disp( ) to display it.
fileID = fopen('randomArray.txt', 'r');
line = fgets(fileID);
disp(line);


%step5
%Use fscanf( ) and format '%f' to read the 4 numbers into a new 1 x 4 array. Use fclose( ) to
%close the file.
fseek(fileID, 0, 'bof'); 
newArray = fscanf(fileID, '%f', [1, 4]);
fclose(fileID);

%Calculate the error between the original array and the array read from the text file. Display the
%error by writing the error without using ; at the end.
error = randomArray - newArray;
disp('Error between original and read array:');
disp(error)
