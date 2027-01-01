%ENSC 180 lab9:
%function for discrete fourier transform and denoising 
%Krishang Sarkar, 16th March 2026
function lab9(threshold)

rng("default");

% Step 1: Create clean signal
%sampling frequency 256hz
t = (0:255)/256;%time values from (0 to 255)/256
f1 = 1; f2 = 10; f3 = 20;

x0 = 3*sin(2*pi*f1*t) + cos(2*pi*f2*t) + 2*sin(2*pi*f3*t);%signal function

% Step 2: Add noise
noise = randn(1,256);%normal randon number generation
x = x0 + noise;

% Step 3: Plot signals
f1 = figure;
fig1 = tiledlayout(3,1);%3figues in one
% Clean signal
nexttile;
plot(t, x0, 'b', 'LineWidth', 1.5);%blue soldi function
title('Clean Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;
% Noisy signal
nexttile;
plot(t, x, 'r', 'LineWidth', 1.5);%red solid
title('Noisy Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

% Step 4: FFT
y = fft(x);
f2 = figure;
fig2 = tiledlayout(2,1);%2figues in one

freq = (0:255)/256;

% Before denoising
nexttile;
plot(freq, abs(y), 'k', 'LineWidth', 1.5);%black solid function
title('DFT Magnitude of Noisy Signal');
xlabel('Normalized Frequency');
ylabel('|Y(f)|');
grid on;


% Step 5: Denoising
y(abs(y) < threshold) = 0;

% After denoising
nexttile;
plot(freq, abs(y), 'g', 'LineWidth', 1.5);%green solid function
title(['DFT Magnitude After Denoising (Threshold = ', num2str(threshold), ')']);
xlabel('Normalized Frequency');
ylabel('|Y(f)|');
grid on;

% Step 6: IFFT
xrec = ifft(y);

% Step 7: MSE
mse = mean((x0 - xrec).^2);
disp(['MSE = ', num2str(mse)]);

% Plot reconstructed signal
figure(f1);
nexttile;
plot(t, real(xrec), 'm', 'LineWidth', 1.5);
title('Reconstructed Signal (After Denoising)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

end