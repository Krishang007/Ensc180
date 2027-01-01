% Lab 1 — SECTION A: MATLAB BASICS & ARRAY OPERATIONS
% ------------------------------------------------------------------------------
% INSTRUCTIONS:
% - Comment-only template. Fill in MATLAB code where indicated.
% - Do NOT change question text. Keep outputs formatted exactly when specified.
% - Topics covered: vector mean/variance (sum), matrix sums, DCT (2x2, 4x4),
%   logical arrays & conditional indexing.
% ------------------------------------------------------------------------------

%% SECTION A: MATLAB BASICS & ARRAY OPERATIONS (20 points)

% Question A1: Find Maximum Element in Matrix (12 pts)
% a) (2 pts) Create a 3×3 matrix with random entries using rand(3)

% b) (3 pts) Find the maximum element and its row/column indices

% c) (4 pts) Print in this EXACT format:
%            Max(A) is A( 3, 3) = 0.9575

%    - Use fprintf with %2d for indices and %5.4f for value
% d) (3 pts) Show your work — display A and intermediate steps
% d) Display A and steps:
% --- YOUR WORK BELOW ---
% [a] Create A:
A=rand(3)
% [b] Compute max and indices:
% Use linear indexing to find the max, then convert to (row,col)
[maxVal, linearIndex] = max(A(:));
[row, col] = ind2sub(size(A), linearIndex);
% [c] Print formatted:
%
fprintf('Max(A) is A(%2d, %2d) = %5.4f\n', row, col, maxVal);
% [d] Display A and steps:
%
disp('Matrix A:');
disp(A);
disp('Maximum Value and Indices:');
disp(['Max Value: ', num2str(maxVal)]);
disp(['Row: ', num2str(row), ', Column: ', num2str(col)]);
%

% ------------------------------------------------------------------------------
% Question A2: Array Statistics (8 pts)
% Given: A = [3.1, 5.8, 6.3, 2.6, 2.1, 7.0, 5.0, 8.2, 4.2]
%
% a) (1 pt) Size of the array
% b) (1 pt) Minimum and maximum values
% c) (2 pts) Mean and median values
% d) (2 pts) Standard deviation
% e) (2 pts) Sorted array (ascending)
%
% --- YOUR WORK BELOW ---
% Define A:
A = [3.1, 5.8, 6.3, 2.6, 2.1, 7.0, 5.0, 8.2, 4.2]
%
% [a] Size and number of elements:
arraySize = size(A)
numElements = numel(A)
%
% [b] Min & Max:
[minVal, minIndex] = min(A)
[maxVal, linearIndex] = max(A(:))
%
% [c] Mean & Median:
meanVal = mean(A);
medianVal = median(A);
%
% [d] Standard deviation:
stdDev = std(A);
%
% [e] Sort ascending:
sortedArray = sort(A);
%

% ==============================================================================

%% SECTION A: VECTORS & MATRICES (20 points)

% A1: Vector Statistics (10 pts)
% Given: V = [12, 8, 3, 15, 7, 9, 11, 6, 14, 5]
% a) (5 pts) Use sum() to calculate the mean of V (mean = sum(V)/numel(V))
% b) (5 pts) Use sum() to calculate the variance of V:
%            var = (1/N) * sum( (V - mean).^2 ), where N = numel(V)
%
% --- YOUR WORK BELOW ---
% Define V:
%
% [a] Mean using sum():
%
% [b] Variance using sum() only (no var()):
%

% ------------------------------------------------------------------------------
% A2: Magic Matrix Operations (10 pts)
% Given: M = magic(5)
% a) (2 pts) Sum of column 3
% b) (2 pts) Sum of row 2
% c) (2 pts) Sum of main diagonal (M(k,k), k=1..5) — hint: diag(M)
% d) (2 pts) Logical array of elements > 15
% e) (2 pts) Set all elements > 20 to 100 and display modified matrix
%
% --- YOUR WORK BELOW ---
% Define M:
%
% [a] Column 3 sum:
%
% [b] Row 2 sum:
%
% [c] Main diagonal sum:
%
% [d] Logical > 15:
%
% [e] Replace > 20 with 100:
%

% ==============================================================================

%% PRACTICE SET 2 — VECTORS & MATRICES (20 points)

% A1: Vector Operations (10 pts)
% Given: A = [22, 18, 25, 19, 21, 23, 20, 24, 17, 26]
% a) (5 pts) Mean using sum()
% b) (5 pts) Variance using sum()
%
% --- YOUR WORK BELOW ---
% Define A:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Matrix Analysis (10 pts)
% Given: B = magic(4)
% a) (2 pts) Sum of column 2
% b) (2 pts) Sum of row 4
% c) (2 pts) Sum of diagonal elements
% d) (2 pts) Count elements that are even (logical indexing)
% e) (2 pts) Set all odd elements to 0 (logical indexing, no loops)
%
% --- YOUR WORK BELOW ---
% Define B:
%
% [a] Col 2 sum:
%
% [b] Row 4 sum:
%
% [c] Diagonal sum:
%
% [d] Count evens:
%
% [e] Set odds to 0:
%

% ==============================================================================

%% PRACTICE SET 3 — VECTORS & MATRICES (20 points)

% A1: Mean & Variance (10 pts)
% Vector: X = [45, 52, 38, 61, 49, 55, 41, 58, 47, 51]
% a) (5 pts) Mean using sum()
% b) (5 pts) Variance using sum()
%
% --- YOUR WORK BELOW ---
% Define X:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Matrix Diagonal & Anti-diagonal (10 pts)
% Given: M = magic(6)
% a) (3 pts) Main diagonal sum using diag()
% b) (3 pts) Anti-diagonal sum using fliplr() and diag()
% c) (2 pts) Which sum is larger?
% d) (2 pts) Create logical array for elements < 10
%
% --- YOUR WORK BELOW ---
% Define M:
%
% [a] Main diagonal sum:
%
% [b] Anti-diagonal sum:
%
% [c] Comparison:
%
% [d] Logical < 10:
%

% ==============================================================================

%% PRACTICE SET 4 — VECTORS & MATRICES (20 points)

% A1: Statistics (10 pts)
% V = [33, 28, 41, 36, 39, 44, 31, 38, 43, 35]
% a) (5 pts) Mean
% b) (5 pts) Variance
%
% --- YOUR WORK BELOW ---
% Define V:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Matrix Indexing & Logic (10 pts)
% A = [10, 35, 20; 15, 40, 25; 30, 45, 5]
% a) (2 pts) Element at position (2,3)
% b) (2 pts) Entire row 1
% c) (2 pts) Entire column 2
% d) (2 pts) Logical array for elements >= 30
% e) (2 pts) Set all elements <= 15 to -1
%
% --- YOUR WORK BELOW ---
% Define A:
%
% [a] A(2,3):
%
% [b] Row 1:
%
% [c] Column 2:
%
% [d] Logical >= 30:
%
% [e] Replace <= 15 with -1:
%

% ==============================================================================

%% PRACTICE SET 5 — MATRICES (20 points)

% A1: Vector Stats (10 pts)
% data = [78, 82, 65, 88, 71, 79, 85, 73, 90, 76]
% a) (5 pts) Mean
% b) (5 pts) Variance
%
% --- YOUR WORK BELOW ---
% Define data:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Magic Matrix (10 pts)
% M = magic(5)
% a) (2 pts) Sum of each row (should all be equal)
% b) (2 pts) Sum of each column (should all be equal)
% c) (2 pts) Sum of main diagonal
% d) (2 pts) Find all elements > 18 (logical indexing)
% e) (2 pts) Replace all elements > 18 with 99
%
% --- YOUR WORK BELOW ---
% Define M:
%
% [a] Row sums:
%
% [b] Column sums:
%
% [c] Main diagonal sum:
%
% [d] Logical > 18:
%
% [e] Replace > 18 with 99:
%

% ==============================================================================

%% PRACTICE SET 6 — ARRAYS & MATRICES (20 points)

% A1: Mean & Variance (10 pts)
% temps = [21.5, 19.3, 22.1, 20.8, 21.9, 22.5, 20.1, 21.4, 22.0, 20.6]
% a) (5 pts) Mean temperature
% b) (5 pts) Variance
%
% --- YOUR WORK BELOW ---
% Define temps:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: 2D Matrix Operations (10 pts)
% A = [5, 12, 8; 15, 9, 6; 11, 7, 13]
% a) (2 pts) Sum of each column
% b) (2 pts) Sum of each row
% c) (2 pts) Sum of diagonal
% d) (2 pts) Count elements between 7 and 12 inclusive
% e) (2 pts) Set all elements equal to 9 to 0
%
% --- YOUR WORK BELOW ---
% Define A:
%
% [a] Column sums:
%
% [b] Row sums:
%
% [c] Diagonal sum:
%
% [d] Count 7..12:
%
% [e] Replace == 9 with 0:
%

% ==============================================================================

%% PRACTICE SET 7 — ARRAYS & STATISTICS (20 points)

% A1: Vector Statistics (10 pts)
% sales = [450, 520, 380, 610, 490, 560, 420, 580, 510, 475]
% a) (5 pts) Mean using sum() and length()
% b) (5 pts) Variance using sum()
%
% --- YOUR WORK BELOW ---
% Define sales:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Matrix Properties (10 pts)
% M = [3, 8, 4; 9, 2, 7; 5, 6, 1]
% a) (2 pts) Sum of row 2
% b) (2 pts) Sum of column 3
% c) (2 pts) Trace using diag() and sum()
% d) (2 pts) Logical array: prime elements (2,3,5,7)
% e) (2 pts) Set all prime numbers to 0
%
% --- YOUR WORK BELOW ---
% Define M:
%
% [a] Row 2 sum:
%
% [b] Column 3 sum:
%
% [c] Trace:
%
% [d] Logical primes:
%
% [e] Replace primes with 0:
%

% ==============================================================================

%% PRACTICE SET 8 — ARRAYS & MATRICES (20 points)

% A1: Height Data Statistics (10 pts)
% heights = [165, 172, 158, 180, 170, 175, 162, 178, 168, 171]
% a) (5 pts) Mean using sum()/length()
% b) (5 pts) Variance using sum()
%
% --- YOUR WORK BELOW ---
% Define heights:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Magic Square Analysis (10 pts)
% M = magic(7)
% a) (2 pts) Sum of row 4
% b) (2 pts) Sum of column 2
% c) (2 pts) Sum of main diagonal using diag()
% d) (2 pts) How many elements are > 30?
% e) (2 pts) Set all elements < 15 to 0 (logical indexing)
%
% --- YOUR WORK BELOW ---
% Define M:
%
% [a] Row 4 sum:
%
% [b] Column 2 sum:
%
% [c] Diagonal sum:
%
% [d] Count > 30:
%
% [e] Replace < 15 with 0:
%

% ==============================================================================

%% SECTION A: VECTORS & MATRICES (20 points)

% A1: Exam Score Statistics (10 pts)
% scores = [78, 85, 72, 91, 80, 87, 75, 89, 82, 86]
% a) (5 pts) Mean score
% b) (5 pts) Variance
%
% --- YOUR WORK BELOW ---
% Define scores:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Matrix Algebra (10 pts)
% A = [4, 7, 2; 8, 1, 9; 3, 6, 5]
% a) (2 pts) Transpose A using A'
% b) (2 pts) Sum all elements
% c) (2 pts) Find elements that are odd numbers (logical indexing)
% d) (2 pts) Replace all even elements with -1
% e) (2 pts) Determinant using det()
%
% --- YOUR WORK BELOW ---
% Define A:
%
% [a] Transpose:
%
% [b] Sum all elements:
%
% [c] Logical odd:
%
% [d] Replace even with -1:
%
% [e] det(A):
%

% ==============================================================================

%% SECTION A: VECTORS & MATRICES (20 points)

% A1: Rainfall Statistics (10 pts)
% rainfall = [45, 52, 38, 61, 48, 55, 42, 58, 50, 54]
% a) (5 pts) Mean rainfall
% b) (5 pts) Variance
%
% --- YOUR WORK BELOW ---
% Define rainfall:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Matrix Properties (10 pts)
% M = [10, 15, 8; 12, 20, 5; 9, 14, 11]
% a) (2 pts) Sum of anti-diagonal using fliplr() and diag()
% b) (2 pts) Determine if M is symmetric (M == M')
% c) (2 pts) Create array of elements that are multiples of 5
% d) (2 pts) Set all odd-positioned elements to 99
%    (odd-positioned in linear indexing: indices 1,3,5,... of M(:))
% e) (2 pts) det(M)
%
% --- YOUR WORK BELOW ---
% Define M:
%
% [a] Anti-diagonal sum:
%
% [b] Symmetry check:
%
% [c] Multiples of 5:
%
% [d] Set odd linear indices to 99:
%
% [e] det(M):
%

% ==============================================================================

%% SECTION A: ARRAYS & STATISTICS (20 points)

% A1: Monthly Sales (10 pts)
% sales = [5200, 5800, 4900, 6100, 5400, 5900, 5100, 6300, 5600, 5700]
% a) (5 pts) Mean monthly sales
% b) (5 pts) Variance
%
% --- YOUR WORK BELOW ---
% Define sales:
%
% [a] Mean:
%
% [b] Variance:
%

% ------------------------------------------------------------------------------
% A2: Matrix Operations (10 pts)
% X = [6, 11, 3; 9, 2, 12; 4, 8, 7]
% a) (2 pts) Determinant
% b) (2 pts) Trace (sum of diagonal)
% c) (2 pts) Logical array: elements > 8
% d) (2 pts) Count elements > 8
% e) (2 pts) Multiply elements > 8 by 2
%
% --- YOUR WORK BELOW ---
% Define X:
%
% [a] det(X):
%
% [b] trace(X):
%
% [c] Logical > 8:
%
% [d] Count > 8:
%
% [e] Double > 8:
%

% ==============================================================================

%% SECTION A: COMPREHENSIVE VECTORS (20 points)

% A1: Advanced Statistics (10 pts)
% measurements = [23.5, 24.1, 22.8, 25.3, 23.9, 24.6, 23.2, 25.1, 24.4, 23.7]
% a) (5 pts) Mean
% b) (5 pts) Variance and standard deviation (std = sqrt(var))
%
% --- YOUR WORK BELOW ---
% Define measurements:
%
% [a] Mean:
%
% [b] Variance & Std:
%

% ------------------------------------------------------------------------------
% A2: Complex Matrix (10 pts)
% M = magic(8)
% a) (2 pts) Largest element
% b) (2 pts) Smallest element
% c) (2 pts) Count elements between 25 and 40 (inclusive)
% d) (2 pts) Sub-matrix M(2:5, 3:7)
% e) (2 pts) Sum of all elements
%
% --- YOUR WORK BELOW ---
% Define M:
%
% [a] Max:
%
% [b] Min:
%
% [c] Count 25..40:
%
% [d] Sub-matrix:
%
% [e] Total sum:
%

% ===========================================================

%% SECTION A: LOGICAL ARRAYS & CONDITIONAL INDEXING (Lecture 1 Focus)

% A1: Logical Creation & Counting (10 pts)
% Given: Z = [5, 12, 8; 15, 9, 6; 11, 7, 13]
% a) (3 pts) Create logical array for elements >= 10
% b) (3 pts) Count how many elements satisfy 7 <= Z <= 12 (inclusive)
% c) (4 pts) Replace all elements equal to 9 with 0 and display updated Z
%
% --- YOUR WORK BELOW ---
% Define Z:
%
% [a] Logical >= 10:
%
% [b] Count 7..12:
%
% [c] Replace == 9:
%

% ------------------------------------------------------------------------------
% A2: Combined Conditions (10 pts)
% Given: R = randi([0, 30], 5, 5)  % random integers
% a) (3 pts) Logical array for (R is even) AND (R > 12)
% b) (3 pts) Set all values in R that satisfy (R < 5) OR (R > 25) to -1
% c) (4 pts) Extract all values in R that are multiples of 3 into a vector
%
% --- YOUR WORK BELOW ---
% Define/Generate R:
%
% [a] Even & > 12:
%
% [b] Set <5 or >25 to -1:
%
% [c] Extract multiples of 3:
%

% ------------------------------------------------------------------------------
