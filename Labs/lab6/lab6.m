%ENSC 180 Lab 6:
%Probability and Statistics:plotting and the study of the 
%                           factorial function(n!)
%Krishang Sarkar, Feb 12th 2026

%step1
%Define a column vector of n including integer from 5 to 13
% (a:b)':syntax for column vector 
n = (5:13)'; 
%step2
%compute the factorial of n  vector
factorials = factorial(n);
%step3
% by using the log 10 compute the log of the factionals of n vector
logFactorials = log10(factorials);
%step4
%using the table() function convert the cell vector in to a table 

%tablefunction creates a table array where data can be strored in tabular
%form using data from existing workspace variables

%factorial tables has 3 columns and 8 rows 
factorialTable = table(n, factorials, logFactorials, 'VariableNames', {'n', 'Factorials', 'LogFactorials'});

%step5
% using tablename.Properties.VariableNames assign ttilte to each row 
factorialTable.Properties.VariableNames = {'n', 'Factorials', 'LogFactorials'};
%In the table e+05 refers to 10^5:e+0m=10^m wher m is the exponent 10 is
%raised to 

%step6
%displaytable 
factorialTable

%step7:plotting data
figure; 
tiledlayout('flow'); 

%figure1(n vs n!)
nexttile;
plot(n, factorials, '--rs', 'LineWidth', 1.5, 'MarkerFaceColor', 'r'); 
%plot properties:
%               color :red
%               linestyle:dashed
%               marker :square
%               linewidth:1.5
xlabel('n '); 
ylabel('Factorials (n!)'); 
title('n vs n!');
grid on;

%figure2(n vs log10(n!))
nexttile;
%plot properties:
%               color : blues
%               linestyle:straight
%               marker :diamond
%               linewidth:1.5
                  
plot(n, logFactorials, '-bd', 'LineWidth', 1.5, 'MarkerFaceColor', 'b'); 
xlabel('n ');
ylabel('log10(n!)');
title('n vs Log10(n!)');
grid on;

