function y = add_awgn(x, snrdB)
% Add white Gaussian noise for a given signal-to-noise ratio (dB).
    noisePower = mean(x.^2) / 10^(snrdB/10);
    y = x + sqrt(noisePower) * randn(size(x));
end
