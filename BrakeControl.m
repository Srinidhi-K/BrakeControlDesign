%% Script for brake controller design

load("stepdata.mat");

s = tf('s');
stepConfig = RespConfig('Delay', 5);                    % Accounting when the step occurs

t = stepdata(:, 1);
v_in = stepdata(:, 2);
p_out = stepdata(:, 3);

%% Determining first order system parameters by inspection of the above plot (without delay)

steadyStateVal = 4.56;
deadTime = 0.083;
stepTime = 5;
riseTime = t(find(p_out > 0.632*steadyStateVal, 1)) - stepTime - deadTime;
gain = steadyStateVal / max(v_in);
tfPlant = gain/(riseTime*s +1);

%% Plant Model accounting a first order delay.
delayTerm = exp(-deadTime * s);
tfPlantWithDelay = gain*delayTerm/(riseTime*s +1);

%% Plant Model with Pade Approximation
padeDelayTerm = (2 - deadTime*s)/(2 + deadTime*s);
tfPade = gain*padeDelayTerm/(riseTime*s +1);

%% Plotting
figure('Name', 'Brake Control System Response', 'NumberTitle', 'off');

plot(t, v_in, 'b--', 'LineWidth', 2);
hold on;
plot(t, p_out, 'r', 'LineWidth', 2);

step(5 * tfPlantWithDelay, [0 14], stepConfig);
step(5 * tfPade, [0 14], stepConfig);

legend({'Input Voltage', 'Output Pressure', 'Model (without Pade Approximation)', 'Model (with Pade Approximation)'});
xlabel('Time (s)', 'FontSize', 11);
ylabel('Amplitude', 'FontSize', 11);
title('Brake Control System - Step Response Comparison', 'FontSize', 13, 'FontWeight', 'bold');
grid on;
hold off;

%% P Controller Design (Pade Filter Aprroximation)

% Obtain the closed loop transfer function for P controller
pControlledplantCLTF = padeCltf(tfPade, 'P');
denCoeffsNormalised = routhComputationPreProcessing(pControlledplantCLTF);
[M, L, stabilityConditions] = routh_hurwitz(denCoeffsNormalised, 'P');
dispRouthComputation(M, L, stabilityConditions, "P"	);

% After tuning, controller tf obtained, C_p = 2.0. Poor Steady State error.

%% PI Controller Design (Pade Filter Aprroximation)

% Obtain the closed loop transfer function for PI controller
piControlledplantCLTF = padeCltf(tfPade, "PI");
denCoeffsNormalised = routhComputationPreProcessing(piControlledplantCLTF);
[M, L, stabilityConditions] = routh_hurwitz(denCoeffsNormalised, 'PI');
dispRouthComputation(M, L, stabilityConditions, "PI");

% After tuning, controller tf obtained, C_pi = 1.5(s + 3.35)/s

%% P Controller Design (Smith-Predictor without time-delay approximation)

% Obtain the closed loop transfer function for P controller
pControlledplantCLTF = smithCltf(tfPlantWithDelay, deadTime, 'P');
denCoeffsNormalised = routhComputationPreProcessing(pControlledplantCLTF);
[M, L, stabilityConditions] = routh_hurwitz(denCoeffsNormalised, 'P');
dispRouthComputation(M, L, stabilityConditions, "P"	);

%% PI Controller Design (Smith-Predictor without time-delay approximation)

% Obtain the closed loop transfer function for P controller
piControlledplantCLTF = smithCltf(tfPlantWithDelay, deadTime, 'PI');
denCoeffsNormalised = routhComputationPreProcessing(piControlledplantCLTF);
[M, L, stabilityConditions] = routh_hurwitz(denCoeffsNormalised, 'PI');
dispRouthComputation(M, L, stabilityConditions, "PI");
















