% Lecture 1 Concepts
% Set 1: A1
v = [12, 8.3, 15, 7, 9.11, 6, 14, 5];

mean_val = sum(v) / length(v)
% ENSC 180 typically uses population variance: divide by N (not N-1)
variance = sum((v - mean_val).^2) / length(v)

% A2
m = magic(5); % 5x5 matrix

col3 = m(:,3)
sum(col3)

row2 = m(2,:)
sum(row2)

% Sum of main diagonal
mainDiagonalSum = sum(diag(m))

% Logical array
con = m > 15

% Replace elements > 20 with 100
m(m > 20) = 100;

%% Lecture 2 Concepts
% B1
m = round(rand(50) * 20);

tic;
for a = 1:size(m,1)
    for b = 1:size(m,2)
        if b == a
            m(a,b) = 0;
        end
    end
end
toc;

tic;
m(1:size(m,1)+1:end) = 0;
toc;

% B2: Dice experiment
total_rolls = 0;

for exp = 1:10
    count = 0;
    six_streak = 0;

    while six_streak < 3
        roll = randi(6);
        count = count + 1;

        if roll == 6
            six_streak = six_streak + 1;
        else
            six_streak = 0;
        end
    end

    fprintf("Took %d rolls to get three 6's in a row\n", count);
    total_rolls = total_rolls + count;
end

average_rolls = total_rolls / 10;
fprintf("Average number of rolls needed: %.2f\n", average_rolls);

%% Lecture 3 Concepts
fprintf("Lecture3Concepts:\n");

figure
x = 0:0.1:2*pi;
y1 = sin(x);
y2 = cos(x);
y3 = sin(x).*cos(x);

set(groot, 'defaultLineLineWidth', 2)

plot(x, y1, 'r-', x, y2, 'b--', x, y3, 'gd');

xlabel('Angle');
ylabel('Values');
title('Trigonometric Functions');
legend('sin(x)', 'cos(x)', 'sin(x)cos(x)');
grid on;

% Histogram
n = 20;
p = 0.5;
randomNumbers = binornd(n, p, [1, 500]);

edges = 0:n;

figure
histogram(randomNumbers, edges);
xlabel('Number of Successes');
ylabel('Frequency');
title('Histogram of Binomial Distribution');
grid on;

%% Section D: Strings & File I/O
% Generate random numbers
randomNumbers = randn(1, 6);

disp('Generated 6 random numbers from randn():');
disp(randomNumbers);

% Write to file
fid = fopen('mydata.txt', 'w');
fprintf(fid, '%8.3f\n', randomNumbers);
fclose(fid);

% Read from file
fid = fopen('mydata.txt', 'r');
loadedData = fscanf(fid, '%f');
fclose(fid);

loadedData = loadedData';

disp('Loaded data from mydata.txt:');
disp(loadedData);

% Compute error
err = norm(randomNumbers - loadedData);
fprintf('Error between original and loaded data: %8.3f\n', err);
