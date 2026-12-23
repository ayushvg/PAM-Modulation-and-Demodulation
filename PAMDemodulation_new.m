% Recovered from the project report. PDF typesetting normalized.
clc;
clear;
close all;

%% PARAMETERS
fs = 10000;                   % Sampling frequency
t = 0:1/ fs :1.2;
fm = 2;                       % Message frequency
Ts = 0.05;                    % Sampling period
duty = 30;                    % Pulse width(%)

%% MESSAGE SIGNAL
m = sin(2* pi * fm * t);

%% FLAT - TOP PAM(TRANSMITTER)

pam = zeros(size(t));

step = round(Ts * fs);                                  % samples per period
on_time = round((duty /100) * Ts * fs);                 % pulse width

for i = 1: step : length(t)

    if i + on_time <= length(t)

        % Mid - point sampling(accurate)
        mid = i + floor(on_time /2);

        pam(i : i + on_time) = m(mid);   % HOLD value

    end
end

%% DEMODULATION

% STEP 1: HOLDING CIRCUIT(again at receiver)
sampled = zeros(size(pam));

dt = 1/ fs;
RC = 0.0005;                  % time constant
alpha = dt / RC;

vc = 0;                     % capacitor voltage

for n = 1: length(pam)

    if pam(n) ~= 0
        % switch ON : charge capacitor
        vc = vc + alpha *(pam(n) - vc);
    else
        % switch OFF : hold value
        vc = vc;

    end

    sampled(n) = vc;
end

% STEP 2: LOW PASS FILTER(LPF)
fc_lpf = 2 * fm;

[b, a ] = butter(2, fc_lpf /(fs /2));

m_rec = filtfilt(b, a, sampled);

%% PLOTTING

figure;

subplot(4,1,1);
plot(t, m, 'b', 'LineWidth', 1.5);
grid on;
title('Message Signal m(t)');
xlabel('Time(s)');
ylabel('Amplitude');
xlim([0 1]);

subplot(4,1,2);
plot(t, pam, 'r', 'LineWidth', 1.5);
grid on;
title('Flat - top PAM Signal');
xlabel('Time(s)');
ylabel('Amplitude');
xlim([0 1]);

subplot(4,1,3);
plot(t, sampled, 'c', 'LineWidth', 1.5);
grid on;
title('After Holding Circuit');
xlabel('Time(s)');
ylabel('Amplitude');
xlim([0 1]);

subplot(4,1,4);
plot(t, m_rec, 'k', 'LineWidth', 1.5);
grid on;
title('Recovered Signal m(t)');
xlabel('Time(s)');
ylabel('Amplitude');
xlim([0 1]);
