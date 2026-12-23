% Recovered from the project report. PDF typesetting normalized.
clc;
clear;
close all;

%% Parameters
fs = 10000;                   % Sampling frequency
t = 0:1/ fs :1;
fm = 2;                       % Message frequency
Ts = 0.05;                    % Sampling period
duty = 30;                    % Pulse width(%)

%% Message Signal
m = sin(2* pi * fm * t);

%% Pulse Train
c = square(2* pi *(1/ Ts) *t, duty);   % -1 to 1
c = (c + 1) /2;                            % Convert to 0 or 1

%% Natural PAM
pam_natural = m .* c;

%% Flat - top PAM(TRUE SAMPLE & HOLD)

pam_flat = zeros(size(t));

% Find pulse ON regions
on_indices = find(c == 1);

% Find start of each pulse(rising edges)
edges = find(diff([0 c ]) == 1);

for k = 1: length(edges)

    start_idx = edges(k);

    % Find end of pulse
    temp = find(c(start_idx : end) == 0, 1);

    if ~isempty(temp)
        end_idx = start_idx + temp - 2;
    else
        end_idx = length(t);
    end

    % Mid - point sampling(best accuracy)
    mid = start_idx + floor((end_idx - start_idx) /2);

    % Hold sampled value
    pam_flat(start_idx : end_idx) = m(mid);
end

%%    Plotting
figure;

subplot(4,1,1);
plot(t, m, 'b', 'LineWidth', 1.5);
grid on;
title('Message Signal m(t)');
xlabel('Time(s)');
ylabel('Amplitude');

subplot(4,1,2);
plot(t, c, 'r', 'LineWidth', 1.5);
grid on;
title('Pulse Train c(t)');
xlabel('Time(s)');
ylabel('Amplitude');

subplot(4,1,3);
plot(t, pam_natural, 'g', 'LineWidth', 1.5);
grid on;
title('Natural PAM Signal');
xlabel('Time(s)');
ylabel('Amplitude');

subplot(4,1,4);
plot(t, pam_flat, 'm', 'LineWidth', 1.5);
grid on;
title('Flat - top PAM Signal(Sample & Hold)');
xlabel('Time(s)');
ylabel('Amplitude');
