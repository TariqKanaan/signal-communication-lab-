function y = fourier_estimate(seg, tseg, t, f0, N)
% Estimate a periodic signal from a noise-only segment with N harmonics.
% c_n = mean( seg .* exp(-j 2 pi n f0 t) ),  over a whole number of periods.
    y = mean(seg) * ones(size(t));
    for n = 1:N
        cn = mean(seg .* exp(-2i*pi*n*f0*tseg));
        y = y + 2 * real(cn * exp(2i*pi*n*f0*t));
    end
end
