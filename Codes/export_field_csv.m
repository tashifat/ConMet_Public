% Export one row per sample. Time restarts at zero for every window.
repoRoot = fileparts(fileparts(mfilename('fullpath')));
d = load(fullfile(repoRoot,'data','cab_field.mat'));
[n,count] = size(d.cab_z_g);
window = repelem((1:count)',n);
time_s = repmat((0:n-1)'/d.fs_Hz,count,1);
speed_mph = d.speed_mph(:);
cab_z_g = d.cab_z_g(:);
samples = table(window,time_s,speed_mph,cab_z_g);
output = fullfile(repoRoot,'data','cab_field.csv');
writetable(samples,output)
fprintf('Wrote %d samples to %s\n',height(samples),output)
