% Estimate the vertical cab acceleration spectrum with Welch averaging.
repoRoot = fileparts(fileparts(mfilename('fullpath')));
data = load(fullfile(repoRoot, 'data', 'cab_field.mat'));
[frequency_Hz, cabPSD] = cab_spectrum(data);

figure('Color', 'w');
semilogy(frequency_Hz, cabPSD, 'LineWidth', 1.3)
xlim([0.5 20])
xlabel('Frequency (Hz)')
ylabel('PSD ((m/s^2)^2/Hz)')
title('Vertical cab acceleration')
grid on
