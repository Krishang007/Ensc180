%ENSC 180 Assign_2:
%Q3:Probability Distribution of an Exam
%     the empirical distribution of exam grades is compared to a normal 
%     distribution with the same mean and standard deviation to determine
%      how closely the data follows a normal model.
%Krishang Sarkar, 2nd March 2026
clear;
clc;
%define and intitialize an Array for Grades:
grades = [...
45 77 42 59 39 50 41 98 66 70, ...
48 63 36 88 47 32 54 69 80 50, ...
19 82 60 96 53 74 37 69 66 86, ...
65 41 49 46 28 67 61 78 51 47, ...
54 62 72 19 83 99 39];
%step1: Plot histogram
figure;
edges = 0:10:100;%every 10%
histogram(grades, edges);
%histogram(grades);
%mean line for the distributin :
  mean_grade = mean(grades);%average of the exam 
  if exist('mean_grade','var')
      xline(mean_grade,'r','LineWidth',2);
  else
      warning('mean_grade not found')
  end
xlabel('Grades');
ylabel('Frequency');
title('Histogram of Exam Grades');
hold on;
%step2: mean and standard deviation for the exam 
% Compute mean and population standard deviation
mean_grade = mean(grades);%average of the exam 
std_grade  = std(grades,1);% standard deviation of the exam
% Display results using sprintf
str1 = sprintf('Mean of grades: %.2f\n', mean_grade);
str2 = sprintf('Population standard deviation: %.2f\n', std_grade);
disp(str1)
disp(str2)
%STEP3:actual probability total within 1st 2nd and 3rd std of the mean 
%actual probability vector
probabilities = zeros(1, 3); % Initialize vector for probabilities
for i = 1:3
    lower_bound = mean_grade - i * std_grade;
    upper_bound = mean_grade + i * std_grade;
    probabilities(i) = sum(grades >= lower_bound & grades <= upper_bound) / length(grades);
end
probabilities
%step4:theoritical total  probability within 1st 2nd and 3rd std of the mean 
%normal probability vector
normalProbabilities = ...
    normcdf(mean_grade + (1:3)*std_grade, mean_grade, std_grade) ...
  - normcdf(mean_grade - (1:3)*std_grade, mean_grade, std_grade);

normalProbabilities
%step 5:Use the function abs( ) to calculate the absolute error between the two probability vectors
%calculated above. Display the result.
absoluteError = abs(probabilities - normalProbabilities);
disp('Absolute error between the two probability vectors:');
disp(absoluteError);
