%%ENSC 180 Lab 7 Q1:
%MIDTERM STATS:USING A HISTOGRAM TO MODEL THE EXAM DISTRIBUTION
%              FOR THE ENSC 180
%Krishang Sarkar, MARCH 5th 2026
%GIVEN INFO:
% Define parameters for the histogram
numStudents = 258;
meanScore = 70.27;
stdDev = 16.71;
%range of the data 
freq = [5 9 13 31 58 62 45 35];%frequecy of marks respect to studeeds
% Step 1: Use normcdf to estimate probability in each score interval
p1 = normcdf(30,meanScore,stdDev); % <30
%subtract for finding studtends in between
p2 = normcdf(40,meanScore,stdDev) - normcdf(30,meanScore,stdDev);  % 30-39
p3 = normcdf(50,meanScore,stdDev) - normcdf(40,meanScore,stdDev);  % 40-49
p4 = normcdf(60,meanScore,stdDev) - normcdf(50,meanScore,stdDev);  % 50-59
p5 = normcdf(70,meanScore,stdDev) - normcdf(60,meanScore,stdDev);  % 60-69
p6 = normcdf(80,meanScore,stdDev) - normcdf(70,meanScore,stdDev);  % 70-79
p7 = normcdf(90,meanScore,stdDev) - normcdf(80,meanScore,stdDev);  % 80-89
%subtract total occurence and data less than 90 
p8 = 1 - normcdf(90,meanScore,stdDev);                     % 90-100
% Convert probabilities to estimated student counts
%assumes the exam scores follow a normal distribution and
% uses the Normal distribution to estimate probabilities of students
estimated = round(numStudents * [p1 p2 p3 p4 p5 p6 p7 p8]);

% Combine actual and estimated values
data = [freq; estimated]';



% Step 2: Plot bar graph
bar(data)

xlabel('Score Range')
ylabel('Number of Students')

legend('Actual','Estimated')

set(gca,'XTickLabel',20:10:90)

title('Actual vs Estimated Exam Distribution')
