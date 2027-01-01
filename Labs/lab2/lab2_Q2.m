%ENSC Lab2_Q2:
%using fucntions and modular code development 
% to understand the use of multdimesional arrays 
% and functions.
%Krishang Sarkar, January 15 2025

%Process Office 1
img1=imread('office1.jpg');
figure ;
imshow(img1);
size(img1)
%img1 store the Red Green and blue components of the image 
%call image stat function 
imgstat1 = getimgstat(img1)

%Process Office 6
img2=imread('office6.jpg');
figure ;
imshow(img2);
size(img2)
%img1 store the Red Green and blue components of the image 
%call image stat function 
imgstat2 = getimgstat(img2)

%new image by merging img 1 and img 2 and dividing them by 2
% This creates a "blend" effect between the two offices
img3=(img1+img2)/2;
%Get stats for the merged image
fprintf('Stats for Merged Image:\n');
imgstat3 = getimgstat(img3)
figure;
imshow(img3);





