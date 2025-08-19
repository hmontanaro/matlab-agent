% test_signal_processing.m
% This script tests advanced MATLAB signal processing functionality:
% 1. Generate a complicated signal
% 2. Design and apply a filter
% 3. Show FFT of original and filtered signal
% 4. Show filter transfer function

% Generate a complicated signal
Fs = 1000; % Sampling frequency (Hz)
t = 0:1/Fs:1-1/Fs; % 1 second
x = sin(2*pi*50*t) + 0.5*sin(2*pi*120*t) + 0.2*randn(size(t)); % 50Hz + 120Hz + noise

% FFT of original signal
X = fft(x);
f = (0:length(X)-1)*Fs/length(X);
figure;
subplot(2,2,1);
plot(f, abs(X));
title('FFT of Original Signal');xlabel('Frequency (Hz)');ylabel('Magnitude');xlim([0 250]);

% Design a lowpass filter
fc = 80; % Cutoff frequency
[b,a] = butter(4, fc/(Fs/2), 'low');
[h,w] = freqz(b,a,1024,Fs);

% Show filter transfer function
subplot(2,2,2);
plot(w, abs(h));
title('Filter Transfer Function');xlabel('Frequency (Hz)');ylabel('Magnitude');xlim([0 250]);

% Filter the signal
y = filter(b,a,x);

% FFT of filtered signal
Y = fft(y);
subplot(2,2,3);
plot(f, abs(Y));
title('FFT of Filtered Signal');xlabel('Frequency (Hz)');ylabel('Magnitude');xlim([0 250]);

% Show filtered signal in time domain
subplot(2,2,4);
plot(t, y);
title('Filtered Signal (Time Domain)');xlabel('Time (s)');ylabel('Amplitude');

grid on;

% Show original and filtered signals together
figure;
plot(t, x, 'b', 'DisplayName', 'Original'); hold on;
plot(t, y, 'r', 'DisplayName', 'Filtered');
title('Original vs Filtered Signal (Time Domain)');
xlabel('Time (s)'); ylabel('Amplitude');
legend;
grid on;
