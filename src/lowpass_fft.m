function y = lowpass_fft(x, fs, fcut)
% Ideal low-pass filter: zero every FFT bin above fcut (for teaching only).
    L = numel(x);
    f = (0:L-1) * fs / L;
    f = min(f, fs - f);
    X = fft(x);
    X(f > fcut) = 0;
    y = real(ifft(X));
end
