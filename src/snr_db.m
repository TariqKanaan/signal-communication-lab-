function r = snr_db(reference, estimate)
% Signal-to-noise ratio (dB) of an estimate against its reference.
    r = 10 * log10(sum(reference.^2) / sum((reference - estimate).^2));
end
