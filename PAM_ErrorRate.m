% Recovered from the project report. PDF typesetting normalized.

clc;
clear;
close all;

%% =========================================================
% Probability of Error vs SNR for 2 - PAM
% ==========================================================

snr_dB = 0:2:12;                % SNR range in dB
N = 1e8;                      % Number of transmitted bits

Pe_theory = zeros(size(snr_dB));
Pe_observed = zeros(size(snr_dB));

for k = 1: length(snr_dB)

    %% Convert SNR from dB to linear
    snr_lin = 10^(snr_dB(k) /10);

    %% Generate random bits
    bits = randi([0 1],1, N);

    %% 2 - PAM Mapping
    % 0 -> -1
    % 1 -> +1
    tx = 2* bits - 1;

    %% Noise generation
    % From SNR = Eb / N0
    % Assuming Eb = 1
    sigma = sqrt(1/(2* snr_lin));

    noise = sigma * randn(1, N);

    %% Received signal
    rx = tx + noise;

    %% Detector(threshold = 0)
    bits_hat = rx > 0;

    %% Observed Probability of Error
    Pe_observed(k) = sum(bits ~= bits_hat) / N;

    %% Expected Probability of Error
    % Pe = 1/2 erfc(sqrt(Eb / N0))
    % Since SNR = Eb / N0 = > Eb / N0 = snr_lin
    Pe_theory(k) = 0.5 * erfc(sqrt(snr_lin));

end

%% Avoid zero values in log plot
Pe_observed(Pe_observed ==0) = 1/ N;

%% =========================================================
% Plot
% ==========================================================
figure;

semilogy(snr_dB, Pe_theory, 'b-o', 'LineWidth',2, 'MarkerSize',7);
hold on;
semilogy(snr_dB, Pe_observed, 'r-s', 'LineWidth',2, 'MarkerSize',7);

grid on;
xlabel('SNR(dB)');
ylabel('Probability of Error');
title('Probability of Error of 2 - PAM vs SNR');
legend('Expected(Theory)', 'Observed(Simulation)');
