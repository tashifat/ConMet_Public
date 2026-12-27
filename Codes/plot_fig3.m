% Fig. 3. Generate the roads and compare measured and modeled cab spectra.
repoRoot = fileparts(fileparts(mfilename('fullpath')));
data = load(fullfile(repoRoot,'data','cab_field.mat'));
model = load(fullfile(repoRoot,'data','fig3.mat'));
[t,z] = generate_road_profiles();
[f,P] = cab_spectrum(data);
band = f >= 0.5 & f <= 20;
assert(isequal(f(band),model.frequency_Hz))
spectra = [P(band),model.model_psd];  % field and four modeled curves
colors = [0.07 0.10 0.13; 0.01 0.26 0.87; 0 0.48 0.33; ...
          0.84 0.32 0.01; 0.55 0.27 0.67];
labels = {'Field','Class A','Class B','Class C','Class D'};

figure('Color','w','Position',[100 100 1160 360])
tiledlayout(1,2,'TileSpacing','compact','Padding','compact')
nexttile
hold on
road = gobjects(4,1);
for c = 4:-1:1
    road(c) = plot(t,z(:,c),'Color',colors(c+1,:),'LineWidth',0.6);
end
set(gca,'XLim',[0 60],'YLim',[-0.111 0.121])
xlabel('(a) Time (s)')
ylabel('Road elevation (m)')
legend(road,labels(2:end),'Location','northoutside','Orientation','horizontal','Box','off')
grid on
box on

nexttile
styles = {'-',':','--','-.','--'};
linespec = gobjects(5,1);
for k = 5:-1:1
    x = model.frequency_Hz;
    y = spectra(:,k);
    linespec(k) = loglog(x,y,styles{k},'Color',colors(k,:),'LineWidth',1.5);
    hold on
    [peak,idx] = max(y);
    loglog(x(idx),peak,'.','Color',colors(k,:),'MarkerSize',15)
end
set(gca,'XLim',[0.5 20],'XTick',[0.5 1 2 3 5 8 12 20], ...
    'YLim',[1e-8 5],'YTick',10.^(-8:2:0))
xlabel('(b) Frequency (Hz)')
ylabel('Acceleration PSD ((m/s^2)^2/Hz)')
legend(linespec,labels,'Location','northoutside','Orientation','horizontal','Box','off')
grid on
box on
set(findall(gcf,'Type','axes'),'FontName','Times New Roman','FontSize',12)
