# Pulse amplitude modulation and demodulation

These MATLAB scripts reproduce the three listings in the digital communication report. Run them separately in MATLAB. They clear the workspace and close existing figures.

| Script | What to inspect |
| --- | --- |
| `PAMGeneration_new.m` | Compare a 2 Hz sine wave with natural and flat-top PAM at 20 pulses/s and 30% duty. |
| `PAMDemodulation_new.m` | Compare the received pulses, RC hold output and recovered waveform after a 4 Hz low-pass filter. |
| `PAM_ErrorRate.m` | Compare simulated and theoretical bit error rates for binary PAM in Gaussian noise from 0 to 12 dB. |

The first two scripts use Signal Processing Toolbox functions (square, butter and filtfilt). The third is a separate digital experiment. Start with N = 1e5 for a quick check. The report uses N = 1e8, which can require several GB of memory. The plot substitutes 1/N when no errors occur. This is a plotting floor, not a measured error rate.

The demodulation listing uses a nonzero amplitude as the hold switch condition. An exactly zero sample will be treated as a hold interval. The listings retain the report's algorithms. Static checks passed. MATLAB runtime has not been verified.
