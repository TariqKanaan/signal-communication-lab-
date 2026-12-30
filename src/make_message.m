function [s, t] = make_message(fs, duration, silence)
% Synthetic "audio" message: a silent lead-in followed by amplitude-modulated tones.
    t = (0 : round((duration + silence) * fs) - 1) / fs;
    tones = [330 770 1250 2410];
    amps  = [0.4 0.25 0.2 0.1];
    s = zeros(size(t));
    for k = 1:numel(tones)
        s = s + amps(k) * sin(2*pi*tones(k)*t);
    end
    envelope = 0.6 + 0.4 * sin(2*pi*3*t);
    s = s .* envelope .* (t >= silence);
end
