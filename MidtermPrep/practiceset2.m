 % Set 2 A1
A = [22,18,25,19,21,23,20,24,17,26];

meanA = sum(A) / length(A)
% ENSC 180 typically uses population variance: divide by N (not N-1)
varianceA = sum((A - meanA).^2) / length(A)

% A2
B = magic(4)

sum(B(:,2)) % sum of column 2
sum(B(4,:)) % sum of row 4
sum(diag(B)) % sum of diagonal

% even elements and set odd to zero
isEven = mod(B,2) == 0
B(~isEven) = 0

%% SECTION B: LOOPS & CONTROL FLOW
% Create a 4×4 matrix where element (i,j) = i*j using nested for loops

matrix4x4L = zeros(4);%zero 4x4x matrix

%iterzate through the matizex
for i = 1:4
    for j = 1:4
        matrix4x4L(i,j) = i * j
    end
end

% Vectorized version
matrix4x4V = (1:4)' * (1:4)

% Check if equal
isequal(matrix4x4L, matrix4x4V)

%% B2
data = [5,12,3,15,8,20,18,6,14,9];

for ii = 1:length(data)
    if data(ii) >= 10 && data(ii) <= 18
        fprintf('Number %d is between 10 and 18\n', data(ii));
    end
end

% Store numbers greater than 10
newData = data(data > 10);

disp('Original Data:')
disp(data)

disp('Values greater than 10:')
disp(newData)
%## SECTION C: PLOTTING 
clearvars

x = linspace(0, 10, 100);
y = exp(-x/5) .* sin(x);

figure
plot(x, y, 'b--', 'LineWidth', 1.5)

xlabel('X')
ylabel('Y')
title('Damped Oscillation')
legend('Damped Oscillation', 'Location', 'best')
grid on
%c2
randomNum=randn(1,1000);
% Create a histogram of the random numbers
figure;
tiledlayout(1,2)
%left
nexttile
histogram(randomNum, 20);
xlabel('Value');
ylabel('Frequency');
title('Histogram of 20 bins');
%rightå
nexttile
histogram(randomNum, 50);
xlabel('Value');
ylabel('Frequency');
title('Histogram of 50 bins');
grid on;
%% Section D: Strings & File I/O
% 3x5 matrix
x = randn(3,5);

fileID = fopen('nums3.bin', 'w');
fwrite(fileID, x, 'double');
fclose(fileID);

% Read first 4 values
fileID = fopen('nums3.bin', 'r');
A = fread(fileID, 4, 'double')
fclose(fileID);

% Read entire matrix
fileID = fopen('nums3.bin', 'r');
B = fread(fileID, [3,5], 'double')
fclose(fileID);
