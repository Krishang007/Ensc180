%ENSC assignment -Q1:
%Question 1:Math and file Operations 
%Krishang Sarkar, Feb 9th 2026
close all;
clear all;

%step1
%define unit coversions 
%meters to mile 
Miles_TO_Metres=1609;
%feet to metre
Metres_TO_Feet = 3.28;
%hours to sec
Hours_TO_Seconds = 3600;

%using vectorixation of array 
speedMPH=linspace(0,100,15)';
speedFeetPerSec = (speedMPH * Miles_TO_Metres / Hours_TO_Seconds) * Metres_TO_Feet;

%concatenate into 15x2 array 
conversionArray =[speedMPH,speedFeetPerSec];

%display the array with 2 decimal places
fprintf('Speed (MPH)    Speed (Feet/Second)\n');
fprintf('%.2f           %.2f\n', conversionArray');

%step 2
text = conversionArray(:);
fileID = fopen("output.bin","wb");
%check if file ID exists or not 
if fileID < 0
    error("Unable to open file");
end
fwrite(fileID,text,"double");
fclose(fileID);

%step3 Read binary file
fileID = fopen("output.bin","rb");
readArray = fread(fileID,[15 2],'double');
fclose(fileID);

readArray

fprintf('Data read from binary file:\n');
fprintf('%.2f\n', readArray);

%step4
s = dir('output.bin')