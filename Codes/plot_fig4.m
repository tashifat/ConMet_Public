% Fig. 4. Signed trailer motion relative to axle 4 with the stock damper.
% The dashed means and spectra use the full 34.41 s record, while the
% visible time history contains only the 15-20 s interval.
repoRoot = fileparts(fileparts(mfilename('fullpath')));
d = load(fullfile(repoRoot,'data','fig4.mat'));
names = {'Displacement (mm)','Velocity (m/s)','Damper force (kN)'};
symbols = {'\Delta','\dot{\Delta}','F_{\mathrm{d}}'};
units = {'mm^2/Hz','(m/s)^2/Hz','kN^2/Hz'};
formats = {'%.1f','%.3f','%.2f'};
limits = [25 0.39 27];
ticks = [20 0.3 20];
psdLimits = [1e-10 1e3;1e-10 1e-1;1e-6 1e2];
psdTicks = {[-8 -3 2],[-8 -5 -2],[-5 -2 1]};

figure('Color','w','Position',[100 100 930 530])
tiledlayout(2,3,'TileSpacing','compact','Padding','compact')
for k = 1:3
    nexttile(k)
    plot(d.time_s,d.motion(:,k),'k','LineWidth',0.9)
    yline(d.mean_abs(k),'--','Color',[0.83 0.10 0.14],'LineWidth',1.3);
    xlim([15 20])
    xticks([15 17.5 20])
    ylim([-1 1]*limits(k))
    yticks([-1 0 1]*ticks(k))
    value = sprintf(formats{k},d.mean_abs(k));
    title({names{k},['Mean $|' symbols{k} '| = ' value '$']},'Interpreter','latex')
    if k==2, xlabel('Time (s)','Interpreter','latex'), end

    nexttile(k+3)
    loglog(d.frequency_Hz,d.motion_psd(:,k),'k','LineWidth',0.9)
    xlim([0.1 400])
    xticks([0.1 1 10 100])
    xticklabels({'0.1','1','10','100'})
    ylim(psdLimits(k,:))
    yticks(10.^psdTicks{k})
    title(['PSD ($\mathrm{' units{k} '}$)'],'Interpreter','latex','FontWeight','normal')
    if k==2, xlabel('Frequency (Hz)','Interpreter','latex'), end
end
set(findall(gcf,'Type','axes'),'TickLabelInterpreter','latex','FontSize',12)
