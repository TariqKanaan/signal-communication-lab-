function q = quantize_uniform(x, bits, A)
% Mid-rise uniform quantiser with 2^bits levels over [-A, A].
    delta = 2 * A / 2^bits;
    index = floor(x / delta);
    index = min(max(index, -2^(bits-1)), 2^(bits-1) - 1);
    q = (index + 0.5) * delta;
end
