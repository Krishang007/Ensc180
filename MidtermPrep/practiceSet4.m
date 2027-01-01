%PRACTICE SET 4
%### A1: Statistics
V = [33, 28, 41, 36, 39, 44, 31, 38, 43, 35];
meanV=sum(V)/length(V);
varV = sum((V-meanV).^2) / length(V)
%### A2: Matrix Indexing & Logic (10 pts)
A = [10, 35, 20; 15, 40, 25; 30, 45, 5]
%element extraction
b=A(2,3)
%rowextraciotn of the whole first row
c=A(1,:)
%Columextraciotn of the whole first row
d=A(:,2)
%logical arraay of elements of greater than 30 
e=(A>=30)
%Set all elements <= 15 to -1
Anew=A
Anew(Anew <= 15) = -1
%## SECTION B: LOOPS
M=randn(100);
% (b) loop version: apply abs only where row > col
Mloop = M;
tStart = tic;
for a = 1:size(M,1)
    for b = 1:size(M,2)
        if a > b
            Mloop(a,b) = abs(Mloop(a,b));
        end
    end
end
t_loop = toc(tStart);

% (c) vectorized version: build mask for row>col and apply
Mvec = M;
mask = tril(true(size(M)),-1);   % logical mask where row > col
tStart = tic;
Mvec(mask) = abs(Mvec(mask));
t_vec = toc(tStart);

% Verify results match and report times
assert(isequal(Mloop, Mvec), 'Loop and vectorized results differ.');
% Report
fprintf("Loop time: %.6f s\n", t_loop);
fprintf("Vectorized time: %.6f s\n", t_vec);
fprintf("Speedup (loop / vector): %.2f\n", t_loop / t_vec);
%B2: String Counter
letters = 'ABAAB CCAA DDC';%(string with spaces)
%Count occurrences of 'A', 'B', 'C', and 'D' using for loop
countA = 0; countB = 0; countC = 0; countD = 0;
for ii = 1:length(letters)
    switch letters(ii)
        case 'A'
            countA = countA + 1;
        case 'B'
            countB = countB + 1;
        case 'C'
            countC = countC + 1;
        case 'D'
            countD = countD + 1;
    end
end
%Display counts for each letter
fprintf('Count of A: %d\n', countA);
fprintf('Count of B: %d\n', countB);
fprintf('Count of C: %d\n', countC);
fprintf('Count of D: %d\n', countD);


