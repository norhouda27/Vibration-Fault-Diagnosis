clear all
close all
clc

Tobs = 0.2;
Frmax = 2000;
Fs = 2.56 * Frmax;
N = 1024;
dt = 1 / Fs;

cd ..
cd mesures
signal1 = xlsread('SB.xlsx');
signal2 = xlsread('BM1.xlsx');
signal3 = xlsread('BM2.xlsx');
signal4 = xlsread('BM3.xlsx');
cd ..
cd programmes

t = (0:dt:(0.2 - dt));

figure;
subplot(2,1,1);
plot(t, signal1(:,1));  
title('Sans balourd');
xlabel('Temps (s)'); ylabel('Amplitude (m/s²)');
ylim([-200, 200]);
grid on;

subplot(2,1,2);
plot(t, signal2(:,1));
title('Balourd M1');
xlabel('Temps (s)'); ylabel('Amplitude (m/s²)');
ylim([-200, 200]);
grid on;

figure;
subplot(2,1,1);
plot(t, signal3(:,1));
title('Balourd M2');
xlabel('Temps (s)'); ylabel('Amplitude (m/s²)');
ylim([-200, 200]);
grid on;

subplot(2,1,2);
plot(t, signal4(:,1));
title('Balourd M3');
xlabel('Temps (s)'); ylabel('Amplitude (m/s²)');
ylim([-200, 200]);
grid on;

% Indicateurs pour signal1 (Sans balourd)
data1 = signal1(:,2);
Ac1 = max(abs(data1));
Acc1 = max(data1) - min(data1);
RMS1 = sqrt(mean(data1.^2));
Fc1 = Ac1 / RMS1;
Kurtosis1 = (1/(1023*0.2)*sum(data1.^2)) / (RMS1^4);
K1 = Ac1 .* RMS1;

% Indicateurs pour signal2 (Balourd M1)
data2 = signal2(:,2);
Ac2 = max(abs(data2));
Acc2 = max(data2) - min(data2);
RMS2 = sqrt(mean(data2.^2));
Fc2 = Ac2 / RMS2;
Kurtosis2 = mean((data2 - mean(data2)).^4) / (RMS2^4) - 3;
K2 = Ac2 .* RMS2;

% Indicateurs pour signal3 (Balourd M2)
data3 = signal3(:,2);
Ac3 = max(abs(data3));
Acc3 = max(data3) - min(data3);
RMS3 = sqrt(mean(data3.^2));
Fc3 = Ac3 / RMS3;
Kurtosis3 = ((1/(1023*0.2)*sum(data3.^2)) / (RMS3^4));
K3 = Ac3 .* RMS3;

% Indicateurs pour signal4 (Balourd M3)
data4 = signal4(:,2);
Ac4 = max(abs(data4));
Acc4 = max(data4) - min(data4);
RMS4 = sqrt(mean(data4.^2));
Fc4 = Ac4 / RMS4;
Kurtosis4 = ((1/(1023*0.2)*sum(data4.^2)) / (RMS4^4));
K4 = Ac4 .* RMS4;

Ac = [Ac1; Ac2; Ac3; Ac4];
Acc = [Acc1; Acc2; Acc3; Acc4];
RMS = [RMS1; RMS2; RMS3; RMS4];
Fc = [Fc1; Fc2; Fc3; Fc4];
K = [K1; K2; K3; K4];
Kurtosis = [Kurtosis1; Kurtosis2; Kurtosis3; Kurtosis4];
noms = {'Sans balourd', 'Balourd M1', 'Balourd M2', 'Balourd M3'};

figure;

% Ac Histogram
subplot(3, 2, 1);
bar(Ac, 'FaceColor', [0.2 0.7 0.8]);
title('Ac');
set(gca, 'XTickLabel', noms, 'XTickLabelRotation', 45);
ylabel('m/s²');
grid on;

% Acc Histogram
subplot(3, 2, 2);
bar(Acc, 'FaceColor', [0.8 0.4 0.6]);
title('Acc');
set(gca, 'XTickLabel', noms, 'XTickLabelRotation', 45);
ylabel('m/s²');
grid on;

% RMS Histogram
subplot(3, 2, 3);
bar(RMS, 'FaceColor', [0.6 0.8 0.2]);
title('RMS');
set(gca, 'XTickLabel', noms, 'XTickLabelRotation', 45);
ylabel('m/s²');
grid on;

% Fc Histogram
subplot(3, 2, 4);
bar(Fc, 'FaceColor', [0.3 0.6 0.9]);
title('Fc');
set(gca, 'XTickLabel', noms, 'XTickLabelRotation', 45);
ylabel('');
grid on;

% K Histogram
subplot(3, 2, 5);
bar(K, 'FaceColor', [0.9 0.5 0.1]);
title('Facteur K');
set(gca, 'XTickLabel', noms, 'XTickLabelRotation', 45);
ylabel('');
grid on;

% Kurtosis Histogram
subplot(3, 2, 6);
bar(Kurtosis, 'FaceColor', [0.7 0.3 0.5]);
title('Kurtosis');
set(gca, 'XTickLabel', noms, 'XTickLabelRotation', 45);
ylabel('');
grid on;

% Calcul du spectre temporel
[Sx, f] = spectre(Fs, signal1(:, 2));
% Visualisation du Spectre de signal Sx(f)
figure;
N = length(Sx);
plot(f(1:N/2), abs(Sx(1:N/2)));
title('Spectre du Signal');
xlabel('Fréquence (Hz)');
ylabel('Amplitude');
xlim([0 2000]);