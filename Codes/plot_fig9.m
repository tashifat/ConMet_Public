% Fig. 9. Belt-drive measurements and load-power comparisons.
% Only the displayed data are included. The line and R-squared come from
% the original full fit, before decimation for the force-velocity panel.
repoRoot = fileparts(fileparts(mfilename('fullpath')));
d = load(fullfile(repoRoot,'data','fig9.mat'));
figure('Color','w','Position',[100 100 1200 360])
tiledlayout(1,3,'TileSpacing','compact','Padding','compact')
nexttile
plot(d.velocity_m_s,d.force_kN,'Color',[0.09 0.37 0.67])
hold on
plot(d.fit_line(:,1),d.fit_line(:,2),'k--','LineWidth',1.4)
b = diff(d.fit_line(:,2)) / diff(d.fit_line(:,1));
text(-0.21,1.10,sprintf('b_{eq} = %.2f kN·s/m',b))
text(0.22,-0.57,sprintf('R^2 = %.3f',d.fit_R2),'HorizontalAlignment','right')
axis([-0.23 0.26 -0.75 1.24])
xlabel('(a) Velocity (m/s)')
ylabel('Force (kN)')

nexttile
% Profiles A-C at 1.2 ohm. NaNs mark bins omitted from the plot.
colors = [0.09 0.37 0.67; 0 0.50 0.41; 0.80 0.27 0.04];
styles = {'o-','s--','^-'};
hold on
for k = 1:3
    plot(d.frequency_Hz,d.phase_deg(:,k),styles{k},'Color',colors(k,:), ...
        'MarkerFaceColor',colors(k,:),'LineWidth',1.2,'MarkerSize',5)
end
axis([0.45 4.18 -44 1])
xticks(1:4)
xlabel('(b) Frequency (Hz)')
ylabel('Phase (degrees)')
legend('A','B','C','Location','southwest','Orientation','horizontal','Box','off')
box on

nexttile
% Each group uses a synchronized 15 s window. Subscripts 1 and 2 denote
% 1.2 and 2.2 ohm loads, respectively.
bars = bar(d.power_W,'grouped');
bars(1).FaceColor = [0.20 0.27 0.32];
bars(2).FaceColor = [0.33 0.69 0.62];
bars(3).FaceColor = [0.95 0.69 0.36];
xticks(1:6)
xticklabels({'A_1','A_2','B_1','B_2','C_1','C_2'})
ylim([0 10.8])
xlabel('(c) Profile and load')
ylabel('Mean load power (W)')
legend('Measured','Fit at measured v','Fit at simulated v','Location','northwest','Box','off')
set(findall(gcf,'Type','axes'),'FontName','Times New Roman','FontSize',12,'YGrid','on')
