# Pulse amplitude modulation and signal recovery

`MATLAB` · `Signal Processing Toolbox` · `Digital communication`

What happens to a sine wave when each pulse holds just one amplitude? In the left plot, natural PAM follows the message during the gate. Flat-top PAM holds a single midpoint sample. The right plot shows the hold circuit and the recovered waveform.

| Generation | Recovery |
| --- | --- |
| ![Message, gate, natural and flat-top PAM](assets/sampling.png) | ![Message, flat-top signal, held signal and filtered output](assets/recovery.png) |

[Full project report](assets/PAM_Report.pdf) · [Wide waveform view](assets/generation.png) · [Binary PAM error curve](assets/ber.png)

## Run the three experiments

Extract the repository. Open the folder in MATLAB and save your work first. Each script clears variables and closes figures. Run the following commands separately.

| Command and source | What to inspect |
| --- | --- |
| [PAMGeneration_new](PAMGeneration_new.m) | Compare a 2 Hz sine wave, a 20 Hz gate, natural PAM and flat-top pulses. |
| [PAMDemodulation_new](PAMDemodulation_new.m) | Follow the sampled signal through an RC hold stage and a 4 Hz low-pass filter. |
| [PAM_ErrorRate](PAM_ErrorRate.m) | Compare simulated and theoretical binary error probability from 0 to 12 dB. |

The first two scripts use `square`, `butter` and `filtfilt` from Signal Processing Toolbox. The error-rate script uses base MATLAB and sets $N=10^8$. This can require several GB of memory. For a quick check, try $10^5$ bits in a local copy. Expect more variability at high signal-to-noise ratios.

## Where the flat top comes from

The simulation grid is 10 kHz. The sampling pulse repeats every 50 ms. At 30% duty, its nominal width is 15 ms.

```mermaid
flowchart TD
    A["2 Hz message"] --> B["Multiply by gate"]
    G["20 Hz gate"] --> B
    B --> C["Natural PAM"]
    A --> D["Sample at pulse midpoint"]
    G --> D
    D --> E["Flat-top PAM"]
    E --> F["RC hold"]
    F --> H["Low-pass filter"]
    H --> I["Recovered message"]
```

For a binary gate $c(t)$, natural sampling gives $s(t)=m(t)c(t)$. Flat-top sampling replaces the varying message within each pulse by a constant value. The receiver uses a 0.5 ms RC time constant and zero-phase filtering. This last step processes the signal offline.

## Separate experiment · binary PAM in Gaussian noise

The transmitter maps bits to −1 and +1. The detector compares the noisy sample with zero. With $\gamma=E_b/N_0$ in linear units, the reference probability is

$$
P_b=\frac{1}{2}\operatorname{erfc}(\sqrt{\gamma}).
$$

![Reported theoretical and observed binary PAM error probability](assets/ber.png)

The script replaces zero observed error rates with $1/N$ for logarithmic plotting. A point at that floor does not establish a measured error probability of $1/N$.

## Limits and next experiment

The receiver uses nonzero pulse amplitude to trigger charging, so a true zero sample can be mistaken for a hold interval. Its inclusive indexing also adds one grid sample to each complete pulse. A useful follow-up is to compare the recovered waveform with a receiver switched by the gate itself.

Figures and code come from the team report. The public PDF omits roll numbers. The listings retain the original algorithms.

## Project team

Assir Thota, Ayush Vaibhav Gond, Shreya Mohanty and Srijan Gupta  
Digital Communication · Gati Shakti Vishwavidyalaya · Dr. Kiran Gunde
