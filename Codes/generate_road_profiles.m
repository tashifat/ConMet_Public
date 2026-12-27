function [time_s, elevation_m] = generate_road_profiles()
%GENERATE_ROAD_PROFILES Recreate the four Fig. 3(a) road profiles at 65 mph.
% Columns are A, B, C, D. Return 60 seconds including both endpoints.
saved = rng;
restore = onCleanup(@() rng(saved));
fs = 1000;
speed = 65 * 0.44704;                        % m/s
n = 270 * fs;
dn = 1 / (n * (1/fs) * speed);               % cycles per metre
bin = (ceil(0.01/dn):floor(10/dn))';
G0 = [16 64 256 1024] * 1e-6;               % m^3 at 0.1 cycles/m
time_s = (0:60*fs)' / fs;
keep = 30*fs + (1:numel(time_s));            % discard warm-up
elevation_m = zeros(numel(time_s),4);

for c = 1:4
    rng(5600000 + 1000*c + 1, 'twister')
    density = G0(c) * (bin*dn/0.1).^(-2);
    phase = 2*pi * rand(size(bin));
    % Conjugate frequency pairs give a real random-phase harmonic sum.
    X = zeros(n,1);
    X(1+bin) = -1i * n * exp(1i*phase) .* sqrt(density*dn/2);
    X(n+1-bin) = conj(X(1+bin));
    z = ifft(X, 'symmetric');
    elevation_m(:,c) = z(keep);
end
end
