%ENSC 180 lab9_script :
%function for discrete fourier transform and denoising 
%Krishang Sarkar, 16th March 2026
%scipt which calls the functionlab9.m and inputes the threshold values
clc;
clear;
close all;

% Threshold values to test
thresholds = [100, 150, 250];

% Run the function for each threshold
for i = 1:length(thresholds)
    fprintf('\nRunning lab9 with threshold = %d\n', thresholds(i));
    lab9(thresholds(i));
end