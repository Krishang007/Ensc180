%set1 b1
m = round(rand(50) * 20);

tic;

for a = 1:size(m,1)%iterate row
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
%b2:
%Uses a while loop to count how many times you need to roll a 6-sided die (using `randi(6)`) 
% to get three 6's in a row
count = 0;%loop counter variable 
consecutiveSixes = 0;%number of consecutive sides 
while consecutiveSixes < 3
    roll = randi(6);
    count = count + 1;
    if roll == 6
        consecutiveSixes = consecutiveSixes + 1;
    else
        consecutiveSixes = 0;
    end
end
%Create a 4×4 matrix where element (i,j) = i*j using nested for loops
matrix4x4L = zeros(4); % Initialize a 4x4 matrix
for i = 1:4
    for j = 1:4
        matrix4x4L(i,j) = i * j; % Fill the matrix with the product of indices
    end
end
%vectorized 
matrix4x4V = (1:4)' * (1:4); % Vectorized creation of the 4x4 matrix
%check if vectorized and looped are same
isequal(matrix4x4L, matrix4x4V) % Check if both matrices are the same
%if returns 1 then condition is true 
%B2
data =[5,12,3,15,8,20,18,6,14,9];
for ii = 1:length(data)
    %find numbers between 10 and 18 
    if data(ii) >= 10 && data(ii) <= 18
        fprintf('Number %d is between 10 and 18\n', data(ii));
    end
end
%stores data greater than 10 
newData = data(data > 10);
disp(data)

disp(newData)

    
