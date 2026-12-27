# ConMet field data

This repository contains highway measurements of vertical truck cab acceleration and vehicle speed, with two MATLAB examples. The related ConMet paper is under review at *IEEE/ASME Transactions on Mechatronics*.

## Quick start

Open the repository folder in MATLAB and run either script.

```matlab
plot_field_data   % Speed and acceleration over time
plot_cab_psd      % Average acceleration power spectral density
```

Change `window` in `plot_field_data.m` to view any of the 11 records. Both scripts use base MATLAB.

## Data

The [data file](data/cab_field.mat) contains 11 nonoverlapping 30-second windows sampled at 500 Hz. Vehicle speed stayed between 62 and 68 mph in each window. The first ten windows come from one recording and the last from a second recording. Treat the windows separately.

| Variable | Description |
| --- | --- |
| `fs_Hz` | Sampling rate in Hz |
| `speed_mph` | Vehicle speed in miles per hour |
| `cab_z_g` | Vertical cab acceleration in g |

Each signal has 15,000 rows and 11 columns, one column per window. The scripts use 9.81 m/s² per g. The spectrum uses four-second Hann segments with 50% overlap and removes the mean of each segment.
