% Estimate the vertical cab acceleration spectrum with Welch averaging.
folder = fileparts(mfilename('fullpath'));
data = load(fullfile(folder, 'data', 'cab_field.mat'));
fs = data.fs_Hz;
a = 9.81 * data.cab_z_g;  % Each column is one 30-second field window.

% Use a 4-second periodic Hann window and 50% overlap within each record.
n = 4 * fs;
w = 0.5 - 0.5 * cos(2*pi*(0:n-1)'/n);
starts = 1:n/2:(size(a,1)-n+1);
powerSum = zeros(n/2+1, size(a,2));
for first = starts
    segment = a(first:first+n-1,:);
    spectrum = fft((segment - mean(segment,1)) .* w);
    powerSum = powerSum + abs(spectrum(1:n/2+1,:)).^2;
end

% Scale to a one-sided density and average across the 11 field windows.
cabPSD = mean(powerSum,2) / (numel(starts) * fs * sum(w.^2));
cabPSD(2:end-1) = 2 * cabPSD(2:end-1);
frequency_Hz = (0:n/2)' * fs / n;

figure('Color', 'w');
semilogy(frequency_Hz, cabPSD, 'LineWidth', 1.3)
xlim([0.5 20])
xlabel('Frequency (Hz)')
ylabel('PSD ((m/s^2)^2/Hz)')
title('Vertical cab acceleration')
grid on
