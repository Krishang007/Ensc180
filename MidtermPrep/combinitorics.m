% Lesson5Concepts — SECTION E: COMBINATORICS & PROBABILITY
% ------------------------------------------------------------------------------
% INSTRUCTIONS:
% - Fill in the solution steps where indicated.
% - Keep MATLAB verification code in the provided areas if required by the prompt.
% - Do NOT change question statements.
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (30 points)
% Question E1: Permutations vs Combinations (10 pts)
% a) (3 pts) Calculate P(8, 3) using P(n,k) = n!/(n-k)!
%    - Show ALL calculation steps
%    - Then verify with MATLAB code
  p = @(n,k) prod((n-k+1):n);
  p(8,3)

% b) (3 pts) Calculate C(8, 3) using C(n,k) = n!/(k!(n-k)!)
%    - Show ALL calculation steps
%    - Then verify with MATLAB code
nchoosek(8,3)
%
% c) (2 pts) Verify the relationship: P(8,3) = C(8,3) × 3!
% MATLAB Verification for (c):
pValue = p(8, 3)
cValue = nchoosek(8, 3)
relationshipCheck = pValue == cValue * factorial(3)
%
% d) (2 pts) Write MATLAB code to demonstrate both calculations
%
% --- YOUR WORK BELOW ---
% [a] Steps:
% 
% [MATLAB Verification for (a)]:
pValue = p(8, 3);
% 
% [b] Steps:
% 
% [MATLAB Verification for (b)]:
cValue = nchoosek(8, 3);
% 
% [c] Relationship check steps:
% [d] MATLAB code to compute P and C and verify:
;
% 
% [d] MATLAB code to compute P and C and verify:
% Calculate P(10, 4) and C(10, 4) for verification

% 
% ------------------------------------------------------------------------------

%% Question E2: Real-World Combinatorics Problem (10 pts)
% Problem: A club has 8 seniors and 6 juniors. Form a committee of 4 with at
%          least 2 seniors. How many different committees are possible?
%
% a) (2 pts) List valid distributions (seniors, juniors)
% b) (3 pts) Calculate committees for each distribution using combinations
% c) (3 pts) Find total number of possible committees
% d) (2 pts) Write MATLAB code to verify your answer
%
% --- YOUR WORK BELOW ---
% [a] Distributions:
case1=nchoosek(8,2)*nchoosek(6,2)
case2=nchoosek(8,3)*nchoosek(6,1)
case3=nchoosek(8,4)*nchoosek(6,0)
% 
% [b] Calculations for each distribution:

case1=nchoosek(8,2)*nchoosek(6,2)
case2=nchoosek(8,3)*nchoosek(6,1)
case3=nchoosek(8,4)*nchoosek(6,0)
% [c] Total:
totalCommittees = case1 + case2 + case3
%
% [d] MATLAB verification:
% 
% ------------------------------------------------------------------------------

%% Question E3: Set Operations & MATLAB Functions (10 pts)
% Given:
 A = [5, 7, 1, 3];
 B = [3, 1, 2, 8];
%
% a) (2 pts) Find A ∪ B using union()
% b) (2 pts) Find A ∩ B using intersect()
% c) (2 pts) Find |A|, |B|, |A ∪ B|
% d) (2 pts) Verify: |A| + |B| = |A ∪ B| + |A ∩ B|
% e) (2 pts) List all 2-letter permutations from {'E','N','G','M'}
%
% --- YOUR WORK BELOW ---
% [a] MATLAB:
union(A,B)
% 
% [b] MATLAB:
intersect(A,B)
% 
% [c] Cardinalities:
length(A)
length(B)
length(union(A,B))
% =
% [d] Inclusion-Exclusion verification:
tf = numel(A) + numel(B) == numel(union(A,B)) + numel(intersect(A,B))

% 
% [e] 2-letter permutations (order matters, no repetition):
letters = {'E','N','G','M'};
perms2 = cell(0,1);
idx = 1;
for i = 1:numel(letters)
    for j = 1:numel(letters)
        if i ~= j
            perms2{idx} = [letters{i} letters{j}];
            idx = idx + 1;
        end
    end
end
disp(perms2);



% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS & PROBABILITY (20 points)
% E1: Permutations & Combinations (10 pts)
% a) (3 pts) Calculate P(10, 4) by hand. Show formula and steps.
% b) (3 pts) Calculate C(10, 4) by hand. Show formula and steps.
% c) (2 pts) Verify with MATLAB: use nchoosek() and factorial()
% d) (2 pts) Show that P(10,4) = C(10,4) × 4!
%
% --- YOUR WORK BELOW ---
% [a] Steps:


% 
% [b] Steps:
% 
% [c] MATLAB verification:
pValue_10_4 = p(10, 4)
cValue_10_4 = nchoosek(10, 4)
% 
% [d] Relationship proof:
relationshipProof = pValue_10_4 == cValue_10_4 * factorial(4)
% 
% ------------------------------------------------------------------------------
% E2: Real-World Problem (10 pts)
% Problem: A lottery picks 6 numbers from 1-49. How many different combinations?
% a) (3 pts) Is this permutation or combination? Why?
% b) (4 pts) Calculate the number of possible combinations
% c) (3 pts) MATLAB code to verify using nchoosek()
%
% --- YOUR WORK BELOW ---
% [a] Reasoning:
   %combinatioj as oder does not matter when pickd a number 
% 
% [b] Calculation:
nchoosek(49,6)
% 
% [c] MATLAB:
% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (20 points)
% E1: Calculate & Verify (10 pts)
% a) (3 pts) P(12, 5) by hand with steps
% b) (3 pts) C(12, 5) by hand with steps
% c) (2 pts) MATLAB code to verify both
% d) (2 pts) Find relationship: P(12,5) / C(12,5) = ?
%
% --- YOUR WORK BELOW ---
% [a]:
p(12,5)
% 
% [b]:
nchoosek(12,5)
% 
% [c] MATLAB:
% 
% [d] Ratio:
p(12,5)/nchoosek(12,5)

% 
% ------------------------------------------------------------------------------
% E2: Application Problem (10 pts)
% Problem: In how many ways can you arrange 5 people in a line?
% a) (2 pts) Permutation or combination? Why?
% b) (3 pts) Calculate by hand: P(5,5) = 5!
% c) (3 pts) Verify with MATLAB
% d) (2 pts) Answer in words
%
% --- YOUR WORK BELOW ---
% [a] Reasoning:
%order matters when arranging people in a line 
% 
% [b] Calculation:
% 
% [c] MATLAB:
p(5,5)
% 
% [d] Statement:
%there are 120 possibilite when arranging 5 people in a line
% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (20 points)
% E1: Calculation & Analysis (10 pts)
% a) (3 pts) P(7,3)
% b) (3 pts) C(7,3)
% c) (2 pts) C(7,4) and compare to C(7,3)
% d) (2 pts) Explain why C(7,3) = C(7,4)
%
% --- YOUR WORK BELOW ---
% [a]:
p(7,3)
% 
% [b]:
nchoosek(7,3)
% 
% [c]:
nchoosek(7,4)

% [d] Explanation:
% 
% ------------------------------------------------------------------------------
% E2: Committee Selection (10 pts)
% Problem: Select 3 people from 5 to form a committee.
% a) (2 pts) P or C? Why?
% b) (3 pts) Calculate by hand
% c) (3 pts) MATLAB code using nchoosek()
% d) (2 pts) Answer statement
%
% --- YOUR WORK BELOW ---
% [a]:
%combination as ordeer does not matter when forming a commitee
% 
% [b]:
% 
% [c] MATLAB:
nchoosek(5,3)
% 
% [d] Statement:
disp('There are 10 possible combinations when forming a committee of 3 people from 5');

% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (20 points)
% E1: Calculation & Relationship (10 pts)
% a) (4 pts) P(9,3) step by step
% b) (4 pts) C(9,3) step by step
% c) (2 pts) Show that P(9,3) = C(9,3) × 3!
%
% --- YOUR WORK BELOW ---
% [a]:
p(9,3)
% 
% [b]:
nchoosek(9,3)
% 
% [c] Verification:
P=nchoosek(9,3)*factorial(3)

% 
% ------------------------------------------------------------------------------
% E2: Permutation Problem (10 pts)
% Problem: 3-digit PIN using digits 0-9 with NO repetition.
% a) (2 pts) P or C? Why?
% b) (3 pts) Calculate by hand
% c) (3 pts) MATLAB code to verify
% d) (2 pts) Answer in words
%
% --- YOUR WORK BELOW ---
% [a]:
disp('order matters when there is no repitions')
% 
% [b]:
p(10,3)
% 
% [c] MATLAB:
% 
% [d] Statement:
disp('720 permuations when ther is no repitions')
% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (20 points)
% E1: Permutation & Combination (10 pts)
% a) (3 pts) P(6,3) with steps
% b) (3 pts) C(6,3) with steps
% c) (2 pts) Which is larger and why?
% d) (2 pts) MATLAB verification using nchoosek() and factorial()
%
% --- YOUR WORK BELOW ---
% [a]:

% 
% [b]:
% 
% [c] Explanation:
% 
% [d] MATLAB:
% 
p(6,3)
nchoosek(6,3)

% ------------------------------------------------------------------------------
% E2: Team Selection Problem (10 pts)
% Problem: Select 4 players from 10 for a basketball team.
% a) (2 pts) P or C? Why?
% b) (3 pts) Calculate by hand
% c) (3 pts) MATLAB code
% d) (2 pts) Full answer in words
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
nchoosek(10,4)
% 
% [d] Statement:
% 
% ------------------------------------------------------------------------------

%% SECTION E: PROBABILITY (20 points)
% E1: Combinatorics Calculations (10 pts)
% a) (3 pts) P(15, 4) step-by-step
% b) (3 pts) C(15, 4) step-by-step
% c) (2 pts) Ratio P(15,4) / C(15,4)
% d) (2 pts) MATLAB verification
%
% --- YOUR WORK BELOW ---
% [a]:
p(15, 4) 
% 
% [b]:
nchoosek(15,4)
% 
% [c] Ratio:
p(15, 4) /nchoosek(15,4)
% 
% [d] MATLAB:
% 
% ------------------------------------------------------------------------------
% E2: Lottery Problem (10 pts)
% Problem: Pick 7 numbers from 1-50.
% a) (2 pts) Is order important? (P or C)
% b) (3 pts) Calculate by hand
% c) (3 pts) MATLAB using nchoosek()
% d) (2 pts) Express answer in millions
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
nchoosek(50,7)
% 
% [c] MATLAB:
% 
% [d] Millions:
% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS & PROBABILITY (20 points)
% E1: Permutations & Combinations (10 pts)
% a) (3 pts) P(11, 3) step by step
% b) (3 pts) C(11, 3) step by step
% c) (2 pts) MATLAB verification (nchoosek, factorial)
% d) (2 pts) Show: P(11,3) / C(11,3) = 3!
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
p(11,3)
nchoosek(11,3)
% 
% [d] Relationship:
p(11,3)/nchoosek(11,3)
% 
% ------------------------------------------------------------------------------
% E2: Password Problem (10 pts)
% Password: 4 characters — Letter, Digit, Letter, Digit (26,10,26,10).
% a) (2 pts) Addition or multiplication principle?
% b) (3 pts) Calculate by hand
% c) (3 pts) MATLAB code
% d) (2 pts) Answer statement
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Statement:
% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (20 points)
% E1: Calculation & Verification (10 pts)
% a) (3 pts) P(8,4) steps
% b) (3 pts) C(8,4) steps
% c) (2 pts) MATLAB verification
% d) (2 pts) Which is larger and why?
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Explanation:
% 
% ------------------------------------------------------------------------------
% E2: Committee Selection (10 pts)
% Problem: Select president, vice-president, secretary from 10 people.
% a) (2 pts) P or C? Why? (order?)
% b) (3 pts) Calculate by hand
% c) (3 pts) MATLAB code (product or factorial)
% d) (2 pts) Answer in words
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Statement:
% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (20 points)
% E1: Calculations (10 pts)
% a) (3 pts) P(13, 5)
% b) (3 pts) C(13, 5)
% c) (2 pts) Verify with MATLAB
% d) (2 pts) Relationship P(13,5)/C(13,5)
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Ratio:
% 
% ------------------------------------------------------------------------------
% E2: Application (10 pts)
% Problem: 3-digit numbers from digits 1-9 with no repetition.
% a) (2 pts) P or C? Why?
% b) (3 pts) Calculate by hand
% c) (3 pts) MATLAB code
% d) (2 pts) Answer statement
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Statement:
% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (20 points)
% E1: Problems (10 pts)
% a) (3 pts) P(16, 3)
% b) (3 pts) C(16, 3)
% c) (2 pts) Verify with MATLAB
% d) (2 pts) Compute P(16,3) - C(16,3)
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Difference:
% 
% ------------------------------------------------------------------------------
% E2: Real Problem (10 pts)
% Problem: Assign 3 students to 3 different tasks.
% a) (2 pts) How many ways?
% b) (3 pts) By hand: P(3,3) = 3!
% c) (3 pts) MATLAB: factorial(3) or nchoosek(3,3)*factorial(3)
% d) (2 pts) Answer in words
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Statement:
% 
% ------------------------------------------------------------------------------

%% SECTION E: COMBINATORICS (20 points)
% E1: Calculation (10 pts)
% a) (3 pts) P(14, 4)
% b) (3 pts) C(14, 4)
% c) (2 pts) Verify in MATLAB
% d) (2 pts) P(14,4) / C(14,4)
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Ratio:
% 
% ------------------------------------------------------------------------------
% E2: Word Problem (10 pts)
% Problem: 5-letter "words" from A,B,C,D,E with no repetition.
% a) (2 pts) P or C?
% b) (3 pts) Calculate by hand
% c) (3 pts) MATLAB
% d) (2 pts) Answer statement
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Statement:
% 
% ------------------------------------------------------------------------------

%% SECTION E: MASTERY LEVEL COMBINATORICS (20 points)
% E1: Complex Calculations (10 pts)
% a) (3 pts) P(20, 5)
% b) (3 pts) C(20, 5)
% c) (2 pts) Verify both with MATLAB
% d) (2 pts) What is C(20,5) / C(20,15)?
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b]:
% 
% [c] MATLAB:
% 
% [d] Identity/Reason:
% 
% ------------------------------------------------------------------------------
% E2: Multi-Part Problem (10 pts)
% Security code:
%  - 2 letters from A-Z
%  - 3 digits from 0-9
%  - 1 special character from 5 choices
% a) (3 pts) Addition or multiplication principle?
% b) (4 pts) Calculate by hand with formula
% c) (2 pts) MATLAB verification
% d) (1 pt) Express answer in scientific notation
%
% --- YOUR WORK BELOW ---
% [a]:
% 
% [b] Calculation:
% 
% [c] MATLAB:
(26^2) * (10^3) * 5
% 
% [d] Scientific notation:
3.38 *10^6
% 
% ------------------------------------------------------------------------------

%% BONUS: Lab 5 Probability (Optional if needed)
% Question E1: Bernoulli Trials Simulation (10 pts)
% Function: simulate_bernoulli(M, N, p)
% a) Inputs: M (experiments), N (trials/experiment), p (success prob)
% b) Use rng('default'); use rand() to generate N×M; success if < p
% c) Sum per column to get successes vector k
% d) Histogram of counts vs k
%
% --- YOUR WORK BELOW ---
% [Function stub - fill if required]
% function k = simulate_bernoulli(M, N, p)
%     % TODO: Implement per instructions
% end
%
% ------------------------------------------------------------------------------
% Question E2: Theoretical vs Experimental Probability (10 pts)
% a) Given experimental vector from E1, compute theoretical:
%    P(k) = nchoosek(n,k)*p^k*(1-p)^(n-k)
% b) Bar plot comparing experimental vs theoretical; legend, colors
% c) Average absolute error
% d) Discuss how error changes as M increases from 10 to 1000
%
% --- YOUR WORK BELOW ---
% [a] Theoretical vector:
% 
% [b] Plot:
% 
% [c] Error:
% 
% [d] Discussion:
% 
% ------------------------------------------------------------------------------

% END OF TEMPLATE