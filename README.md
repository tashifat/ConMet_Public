# ConMet truck suspension energy harvesting

This repository accompanies *Electromechanical Design of Suspension Power Take-Offs for Energy Harvesting in Heavy-Duty Electric Trucks*, under review at *IEEE/ASME Transactions on Mechatronics*. It includes highway measurements, MATLAB scripts for Figures 3, 4 and 9, and CAD files for the truck and belt-driven power take-off (PTO).

## Repository guide

| Folder | Contents |
| --- | --- |
| [Codes](Codes/) | MATLAB scripts and functions for road generation, field measurements and plotting |
| [data](data/) | Cab measurements and plotted data for Figures 3, 4 and 9 |
| [cad](cad/) | Truck drawing (DWG) and belt-drive components (STEP) |
| [media](media/) | Figure previews, truck schematic (PDF) and Supplementary Video S1 |

## Recreate the figures

Download or clone the repository and open the [Codes](Codes/) folder in MATLAB. Run any script below using base MATLAB. The scripts locate the [data](data/) folder automatically.

```matlab
plot_fig3    % Road elevations and cab acceleration spectra
plot_fig4    % Trailer motion relative to axle 4 and damper force
plot_fig9    % Force versus velocity, phase lag and electrical load power
```

| Figure | MATLAB script | What the script does |
| --- | --- | --- |
| [3](media/fig3.png) | [`plot_fig3.m`](Codes/plot_fig3.m) | [Generate Class A–D road profiles](Codes/generate_road_profiles.m) at 65 mph using random-phase harmonics with fixed seeds. Compute the field spectrum from the cab records and overlay the [four modeled spectra](data/fig3.mat) with axle delays. |
| [4](media/fig4.png) | [`plot_fig4.m`](Codes/plot_fig4.m) | Plot [stock suspension data](data/fig4.mat) for a 1 km Class C road at 65 mph. The traces show 15–20 s. The red dashed lines show mean absolute values over the full 34.41 s used for the spectra. |
| [9](media/fig9.png) | [`plot_fig9.m`](Codes/plot_fig9.m) | Plot the [test-bed curves and power values](data/fig9.mat). Panel (a) shows Profile C at 1.2 Ω. Panel (b) compares Profiles A–C at 1.2 Ω. In panel (c), subscripts 1 and 2 represent 1.2 and 2.2 Ω. Each bar uses a 15 s interval. |

To use the generated roads separately, run `[time_s, elevation_m] = generate_road_profiles();`. The four columns give elevation in metres for Classes A through D over 60 seconds at 1 kHz.

The Figure 4 and 9 files contain only the data needed for the plots. The Figure 9 fit uses the original record before subsampling the displayed points.

## Field measurements

[Cab data](data/cab_field.mat) cover 11 nonoverlapping 30-second highway windows at 62–68 mph. The first ten windows come from one recording and the last from a second recording. Analyze each window separately.

| Variable | Contents |
| --- | --- |
| `fs_Hz` | Sampling rate of 500 Hz |
| `speed_mph` | Vehicle speed in mph, one column per window |
| `cab_z_g` | Vertical cab acceleration in g, one column per window |

Each signal has 15,000 rows and 11 columns. The [spectrum calculation](Codes/cab_spectrum.m) converts acceleration using 9.81 m/s² per g and averages the spectra of four-second Hann segments with 50% overlap. It removes the mean of each segment before applying the window.

```matlab
plot_field_data   % Change window to view any of the 11 records
compare_windows   % Compare three windows on common axes
plot_cab_psd      % Plot the average acceleration power spectral density
export_field_csv  % Write ../data/cab_field.csv with time starting at zero in each window
```

![Vehicle speed and vertical cab acceleration for three highway windows](media/field_windows.png)

## CAD files

- **Truck schematic** — [View the PDF](media/truck_schematic.pdf) or [download the AutoCAD drawing](cad/truck_schematic.dwg).
- **Belt-drive prototype** — [Download nine STEP components](cad/belt_drive_STEP.zip), including the mounts, belt, pulleys and linear slide. These are individual reference parts. The STEP timing pulley is 6495K612, while the prototype assembly lists 6495K614.

## Prototype video

[![Linear test bed operating beside an annotated drawing of the belt drive](media/ltb_preview.jpg)](https://raw.githubusercontent.com/tashifat/ConMet_Public/main/media/Supplementary_Video_S1_LTB_Operation.mp4)

[Watch or download Supplementary Video S1 (MP4, 5.9 MB)](https://raw.githubusercontent.com/tashifat/ConMet_Public/main/media/Supplementary_Video_S1_LTB_Operation.mp4). The clip shows the linear test bed in motion, followed by a close-up of the belt and pulleys.
