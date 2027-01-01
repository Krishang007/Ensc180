%%ENSC 180 Assigment 4:
%Q1 – Polynomial Curve Fitting
%Krishang Sarkar, April 6th  2026
clear all
close all
clc
x=2:6;
y=[65 67 75 71 68];
xfit = linspace(2, 6, 100); %100 evenly spaced points
figure;
tiledlayout(2, 2);%make 2x2 subplots grids

for n = 1:4
    p = polyfit(x, y, n)% fit degree-n polynomial
    sym_p = poly2sym(p) % convert to symbolic which treats the expression as mathamatical symbols
    
    yfit = polyval(p, xfit);% evaluate polynomial coeefieciens respect to xfit 
    yest = polyval(p, x);% evaluate polynomial coeefieciens respect to x vector points 
    
    % mean squared error measures the average squared error 
    % between your actual data points and the fitted curve.
    MSE = sum((y - yest).^2) / length(x)
    
    nexttile;
    plot(x, y, 'ro', xfit, yfit, 'b-');%blue solid line/cure with red circle as point markers
    title(['Degree ' num2str(n)]);% convert number to string 
    
end