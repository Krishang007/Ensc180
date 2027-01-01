%%ENSC 180 Lab 8:
%Function for Time Domain Thresholding vs Transform Domain Processing
%Krishang Sarkar, MARCH 12th 2026
function lab8_threshold(T)

%stept1: Load the signal
load handel.mat
% Use only first 25600 samples
y = y(1:25600);

%%step2:Plot original signal
figure;
plot(y);
title('Original Signal');
xlabel('Sample'); ylabel('Amplitude');
%%stept 3:Play original signal
sound(y,Fs)
pause(8)%8sencodns 

%% -------- TIME DOMAIN THRESHOLDING --------
%step 4: threshold small values
y2 = y;
y2(abs(y2) < T) = 0;
% Mean Absolute Error
mae_time = mean(abs(y2 - y));
fprintf('Time Domain MAE = %f\n', mae_time)
% stept4:plot
figure
plot(y2);
title(['Time Domain Thresholding, T = ', num2str(T)])
xlabel('Sample'); ylabel('Amplitude');

%stept6) play sound
sound(y2,Fs);
pause(8);

%% --------STep 7: DCT(discre)) DOMAIN THRESHOLDING --------

y3 = y;

M = 64;

% DCT matrix
C = dct(eye(64));

for k = 1:400
    
    % extract block
    idx = (k-1)*M + 1 : k*M;
    x = y3(idx);
    
    % DCT transform
    z = C * x;
    
    % threshold in DCT domain
    z(abs(z) < T) = 0;
    
    % inverse transform
    x_hat = C' * z;
    
    % replace block
    y3(idx) = x_hat;
    
end

% step 8:Mean Absolute Error
mae_dct = mean(abs(y3 - y));

fprintf('DCT Domain MAE = %f\n', mae_dct)

% step 9:plot
figure
plot(y3);
title(['DCT Domain Thresholding, T = ', num2str(T)]);
xlabel('Sample'); ylabel('Amplitude');
% step10:play sound
sound(y3,Fs)
pause(8)
end
