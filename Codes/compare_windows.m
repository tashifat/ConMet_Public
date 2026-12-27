% Compare three field windows on the same time and amplitude scales.
windows = [1 4 6];  % Choose any three columns from 1 through 11.
repoRoot = fileparts(fileparts(mfilename('fullpath')));
d = load(fullfile(repoRoot,'data','cab_field.mat'));
t = (0:size(d.cab_z_g,1)-1)'/d.fs_Hz;
speed = d.speed_mph(:,windows);
accel = 9.81*d.cab_z_g(:,windows);
limit = ceil(max(abs(accel),[],'all'));
colors = [0.04 0.32 0.54; 0 0.47 0.42; 0.77 0.32 0.11];

figure('Color','w','Position',[100 100 1020 485])
tiledlayout(3,2,'TileSpacing','compact','Padding','compact')
for j = 1:3
    nexttile
    plot(t,speed(:,j),'LineWidth',1.5,'Color',colors(j,:))
    axis([0 30 62 68])
    grid on
    ylabel(sprintf('Window %d',windows(j)))
    if j==1, title('Vehicle speed (mph)'), end
    if j==3, xlabel('Time (s)'), end

    nexttile
    plot(t,accel(:,j),'Color',colors(j,:))
    axis([0 30 -limit limit])
    grid on
    if j==1, title('Vertical cab acceleration (m/s^2)'), end
    if j==3, xlabel('Time (s)'), end
end
set(findall(gcf,'Type','axes'),'FontSize',11,'Box','off','TickDir','out')
