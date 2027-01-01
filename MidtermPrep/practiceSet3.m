% Lecture 1 Concepts
% Set 3: A1
X = [45, 52, 38, 61, 49, 55, 41, 58, 47, 51];
muX = sum(X) / length(X)
varianceX = sum((X - muX).^2) / length(X)
stdDevX = sqrt(varianceX)
%A2
%magic6x6 matrix
M=magic(6);
%sum of diagnol elements
diagSum=sum(diag(M))
%sum of anti diagnol elements 
antiDiagSum = sum(diag(fliplr(M)))
%compage sum of diagnol and antidiagnol which is larger
if diagSum > antiDiagSum
    largerSum = diagSum
else
    largerSum = antiDiagSum
end
%logical array for elements in M less than 10 
logicalArray = M < 10
%## SECTION B: LOOPS & VECTORIZATION
n = 200;

% Part (a)
rng(0)                     % optional reproducibility
M = round(rand(n));       % 200x200 integer matrix

% Part (b) - loop version
A_loop = M;               % copy so both tests start from the same data
tic;
for a = 1:n
    for b = 1:a-1
        A_loop(a,b) = A_loop(a,b) * 2;
    end
end
t_loop = toc;

% Part (c) - vectorized version
A_vec = M;                % fresh copy
mask = tril(true(n), -1);  % logical mask for i>j
tic;
A_vec(mask) = A_vec(mask) * 2;
t_vec = toc;

% Report
fprintf("Loop time: %.6f s\n", t_loop)
fprintf("Vectorized time: %.6f s\n", t_vec)
fprintf("Speedup (loop / vector): %.2f\n", t_loop / t_vec)
%### B2: Counting Loop
%Generate 100 random numbers 1-100
randomNumbers = randi([1, 100], 1, 100);  % Generate 100 random numbers between 1 and 100
%count how many are divisible by 3 using a loop
countDivBy3 = 0;  % Initialize counter
for a = 1:length(randomNumbers)
    if mod(randomNumbers(a), 3) == 0
        countDivBy3 = countDivBy3 + 1;  % Increment counter if divisible by 3
    end
end
%count how many are between 30-70 using for loop 
countBetween30And70 = 0;  % Initialize counter for numbers between 30 and 70
for a = 1:length(randomNumbers)
    if randomNumbers(a) >= 30 && randomNumbers(a) <= 70
        countBetween30And70 = countBetween30And70 + 1;  % Increment counter if within range
    end
end
fprintf('Count divisible by 3: %d\n', countDivBy3)
fprintf('Count between 30 and 70: %d\n', countBetween30And70)
%## SECTION C: PLOTTING
%### C1: Advanced Plot
%x=linspace(0,4*pi,0.05)%0.05 is step size;
x = 0:0.05:4*pi;
y1 = sin(x);% black solid line
y2 = cos(x);%red dashed line
y3 = sin(2*x);% blue dotted line
figure
plot(x, y1, 'k-', ...          % black solid with circle markers
     x, y2, 'r--', ...         % red dashed with square markers
     x, y3, 'b:.', ...          % blue dotted with point markers
     'LineWidth', 1.5, ...
     'MarkerSize', 6)
xlabel('angle(rad)');
ylabel('value');
title('Trignometric Functions');
grid on;  % Add grid for better visualization
hold on ;
%### C2: Histogram Comparison

data = randn(500,1);

% 30 bins with explicit edges
edges = linspace(min(data), max(data), 31);

figure
histogram(data, 'BinEdges', edges, 'Normalization', 'pdf', ...
          'FaceColor', [0.6 0.8 1])

xlabel('Value')
ylabel('Probability Density')
title('Normal Distribution')

hold on
%mu = mean(data);
%xline(mu, 'r', 'LineWidth', 2, 'Label', 'Mean')

grid on
%## SECTION D: FILE I/O & STRINGS
%### D2: Text File with Headers
randomArray=rand(1,5)*30
%file operations 
fid=fopen('temperature.txt','w');
fprintf(fid,'Temperature Data (Celsius):');
fprintf(fid, '\n%6.1f\n', randomArray);  % Write random temperature data to the file
fclose(fid);  % Close the file after writing
%readData
% Read the temperature data from the file
fid = fopen('temperature.txt', 'r');
header = fgetl(fid);  % Read the header line
temperatureData = fscanf(fid, '%f');  % Read the temperature data
fclose(fid);  % Close the file after reading
% Display the header and temperature data
disp(header);
disp(temperatureData);




