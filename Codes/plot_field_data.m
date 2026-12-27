% Plot one 30-second window of measured vehicle speed and cab acceleration.
window = 1;  % Choose 1 through 11
repoRoot = fileparts(fileparts(mfilename('fullpath')));
data = load(fullfile(repoRoot, 'data', 'cab_field.mat'));
time_s = (0:size(data.cab_z_g, 1)-1)' / data.fs_Hz;

figure('Color', 'w');
subplot(2,1,1)
plot(time_s, data.speed_mph(:,window))
ylabel('Speed (mph)')
title(sprintf('Field window %d', window))
grid on

subplot(2,1,2)
plot(time_s, 9.81 * data.cab_z_g(:,window))
ylabel('Cab acceleration (m/s^2)')
xlabel('Time (s)')
grid on
