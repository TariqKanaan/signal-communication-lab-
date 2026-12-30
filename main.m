% Signal processing for a simple communication link (MATLAB / GNU Octave).
% Run this file from the project root. No toolboxes are required.
clear; close all; clc;
addpath('src');
if exist('rng') > 0, rng(1); else, randn('state', 1); end
if ~exist('figures', 'dir'), mkdir('figures'); end

%% Parameters
fs   = 96000;   % sampling rate (Hz)
B    = 4000;    % message bandwidth (Hz)
fc   = 20000;   % carrier frequency (Hz)
f0   = 100;     % fundamental frequency of the periodic noise (Hz)
Tsil = 0.2;     % noise-only lead-in (s), a whole number of noise periods

%% 1. Periodic noise removal with a Fourier series
[s, t] = make_message(fs, 1.0, Tsil);
hum = 0.5 * (2 * mod(f0 * t, 1) - 1);          % sawtooth interference
x = s + hum + 0.005 * randn(size(t));          % microphone signal
quiet = t < Tsil;
active = ~quiet;

orders = [1 5 20 50 100 200 400];
snrN = zeros(size(orders));
for k = 1:numel(orders)
    humHat = fourier_estimate(x(quiet), t(quiet), t, f0, orders(k));
    snrN(k) = snr_db(s(active), x(active) - humHat(active));
end
humHat = fourier_estimate(x(quiet), t(quiet), t, f0, 400);
clean = x - humHat;

fprintf('\n1) Noise removal\n   SNR before: %6.2f dB\n', snr_db(s(active), x(active)));
fprintf('   N = %3d  ->  SNR = %6.2f dB\n', [orders; snrN]);

%% 2. DSB-SC modulation, noisy channel, coherent demodulation
msg = lowpass_fft(clean, fs, B);
tx  = msg .* cos(2*pi*fc*t);
interferer = 0.3 * cos(2*pi*35000*t);
rx  = add_awgn(tx, 20) + interferer;           % 20 dB channel SNR

phases = [0 30 60 85];                         % receiver phase error (degrees)
snrP = zeros(size(phases));
for k = 1:numel(phases)
    y = lowpass_fft(2 * rx .* cos(2*pi*fc*t + phases(k)*pi/180), fs, B);
    snrP(k) = snr_db(msg(active), y(active));
end
y = lowpass_fft(2 * rx .* cos(2*pi*fc*t), fs, B);

fprintf('\n2) Demodulation\n');
fprintf('   phase error = %2d deg  ->  SNR = %6.2f dB\n', [phases; snrP]);

%% 3. Down-sampling and uniform quantisation
M = 6;  fs2 = fs / M;                          % 16 kHz, above 2B
yd = y(1:M:end);
td = t(1:M:end);
A  = max(abs(yd));

bits = 2:10;
sqnr = zeros(size(bits));
for k = 1:numel(bits)
    sqnr(k) = snr_db(yd, quantize_uniform(yd, bits(k), A));
end
fprintf('\n3) Quantisation\n');
fprintf('   bits = %2d  ->  SQNR = %6.2f dB\n', [bits; sqnr]);

%% Figures
zoom = t >= 0.5 & t < 0.53;

f = figure('visible', 'off');
subplot(3,1,1); plot(t(zoom), x(zoom));     title('Microphone signal (with periodic noise)');
subplot(3,1,2); plot(t(zoom), clean(zoom)); title('After subtracting the Fourier series estimate');
subplot(3,1,3); plot(t(zoom), s(zoom));     title('Original message'); xlabel('Time (s)');
save_figure(f, '1_noise_removal');

f = figure('visible', 'off');
semilogx(orders, snrN, 'o-'); grid on;
xlabel('Number of harmonics N'); ylabel('Output SNR (dB)');
title('Effect of the number of harmonics');
save_figure(f, '2_snr_vs_harmonics');

f = figure('visible', 'off');
freq = (0:numel(t)-1) * fs / numel(t);
half = freq <= fs/2;
sig = {msg, rx, y};
name = {'Message', 'Received (modulated + noise + interferer)', 'Demodulated'};
for k = 1:3
    S = abs(fft(sig{k})) / numel(t);
    subplot(3,1,k); plot(freq(half)/1000, S(half)); title(name{k});
end
xlabel('Frequency (kHz)');
save_figure(f, '3_spectra');

f = figure('visible', 'off');
z = td >= 0.5 & td < 0.505;
plot(td(z), yd(z), '-', td(z), quantize_uniform(yd(z), 3, A), 'o-'); grid on;
legend('Sampled', '3-bit quantised'); xlabel('Time (s)'); title('Uniform quantisation');
save_figure(f, '4_quantisation');

f = figure('visible', 'off');
plot(bits, sqnr, 'o-', bits, sqnr(end) + 6.02*(bits - bits(end)), '--'); grid on;
legend('Measured', '6.02 dB per bit', 'location', 'northwest');
xlabel('Bits per sample'); ylabel('SQNR (dB)'); title('Quantisation quality');
save_figure(f, '5_sqnr_vs_bits');
