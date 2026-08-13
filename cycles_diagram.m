% MATLAB Script for GET206 Problem Set 4 - Problem 2(a)
% Plots exact P-V and T-S diagrams for the four-process ideal gas cycle

clear; clc; close all;

% --- Air Properties & Constants ---
R = 287;          % Specific gas constant (J/kg*K)
cv = 716;         % Specific heat at constant volume (J/kg*K)
gamma = 1.4;      % Heat capacity ratio (cp/cv)

% --- Selected State Boundary Values ---
V1 = 0.10;        % Volume at State 1 (m^3)
V4 = 0.20;        % Volume at State 4 (m^3)
V2 = 0.50;        % Volume at State 2 (m^3)
V3 = V2;          % Isochoric process (2->3)

T1 = 600;         % Temperature at State 1 (K)
T4 = T1;          % Isothermal process (4->1)

% --- State Calculations ---
% 1->2 Isentropic expansion: T2 = T1 * (V1/V2)^(gamma-1)
T2 = T1 * (V1 / V2)^(gamma - 1);

% 3->4 Isentropic compression: T3 = T4 * (V3/V4)^(gamma-1)
T3 = T4 * (V3 / V4)^(gamma - 1);

% Pressures at states (in kPa)
P1 = (R * T1 / V1) / 1000;
P2 = (R * T2 / V2) / 1000;
P3 = (R * T3 / V3) / 1000;
P4 = (R * T4 / V4) / 1000;

% Entropies relative to State 1 (S1 = 0)
S1 = 0;
S2 = S1;                                 % Isentropic (1->2)
S3 = S2 + cv * log(T3 / T2);             % Isochoric (2->3)
S4 = S3;                                 % Isentropic (3->4)

% --- Process Path Data Generation ---

% Process 1 -> 2: Reversible Adiabatic Expansion
V_12 = linspace(V1, V2, 200);
P_12 = P1 * (V1 ./ V_12).^gamma;
T_12 = T1 * (V1 ./ V_12).^(gamma - 1);
S_12 = S1 * ones(1, 200);

% Process 2 -> 3: Isochoric Heat Addition
V_23 = V2 * ones(1, 200);
P_23 = linspace(P2, P3, 200);
T_23 = linspace(T2, T3, 200);
S_23 = S2 + cv * log(T_23 ./ T2);

% Process 3 -> 4: Reversible Adiabatic Compression
V_34 = linspace(V3, V4, 200);
P_34 = P3 * (V3 ./ V_34).^gamma;
T_34 = T3 * (V3 ./ V_34).^(gamma - 1);
S_34 = S3 * ones(1, 200);

% Process 4 -> 1: Isothermal Heat Rejection
V_41 = linspace(V4, V1, 200);
P_41 = P4 * (V4 ./ V_41);
T_41 = T4 * ones(1, 200);
S_41 = S4 + R * log(V_41 ./ V4);

% --- Figure Plotting ---
figure('Name', 'Thermodynamic Cycle Diagrams', 'Position', [150, 150, 1100, 480]);

% 1. P-V Diagram Plot
subplot(1, 2, 1);
hold on; grid on; box on;
plot(V_12, P_12, 'b-',  'LineWidth', 2, 'DisplayName', '1->2 Adiabatic Expansion');
plot(V_23, P_23, 'r-',  'LineWidth', 2, 'DisplayName', '2->3 Isochoric Heat Addition');
plot(V_34, P_34, 'g-',  'LineWidth', 2, 'DisplayName', '3->4 Adiabatic Compression');
plot(V_41, P_41, 'm-',  'LineWidth', 2, 'DisplayName', '4->1 Isothermal Heat Rejection');

% State Point Markers
plot([V1, V2, V3, V4], [P1, P2, P3, P4], 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 6);
text(V1*0.93, P1*1.04, '1', 'FontSize', 12, 'FontWeight', 'bold');
text(V2*1.02, P2*0.92, '2', 'FontSize', 12, 'FontWeight', 'bold');
text(V3*1.02, P3*1.03, '3', 'FontSize', 12, 'FontWeight', 'bold');
text(V4*0.95, P4*0.92, '4', 'FontSize', 12, 'FontWeight', 'bold');

xlabel('Volume, V (m^3)', 'FontSize', 11);
ylabel('Pressure, P (kPa)', 'FontSize', 11);
title('P-V Diagram', 'FontSize', 13);
legend('Location', 'northeast');

% 2. T-S Diagram Plot
subplot(1, 2, 2);
hold on; grid on; box on;
plot(S_12, T_12, 'b-',  'LineWidth', 2, 'DisplayName', '1->2 Adiabatic Expansion');
plot(S_23, T_23, 'r-',  'LineWidth', 2, 'DisplayName', '2->3 Isochoric Heat Addition');
plot(S_34, T_34, 'g-',  'LineWidth', 2, 'DisplayName', '3->4 Adiabatic Compression');
plot(S_41, T_41, 'm-',  'LineWidth', 2, 'DisplayName', '4->1 Isothermal Heat Rejection');

% State Point Markers
plot([S1, S2, S3, S4], [T1, T2, T3, T4], 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 6);
text(S1-18, T1+10, '1', 'FontSize', 12, 'FontWeight', 'bold');
text(S2-18, T2-15, '2', 'FontSize', 12, 'FontWeight', 'bold');
text(S3+8,  T3+10, '3', 'FontSize', 12, 'FontWeight', 'bold');
text(S4+8,  T4-15, '4', 'FontSize', 12, 'FontWeight', 'bold');

xlabel('Entropy, S (J/K)', 'FontSize', 11);
ylabel('Temperature, T (K)', 'FontSize', 11);
title('T-S Diagram', 'FontSize', 13);
legend('Location', 'northeast');

sgtitle('Ideal Gas Cycle (PS4 Problem 2)', 'FontSize', 14, 'FontWeight', 'bold');
