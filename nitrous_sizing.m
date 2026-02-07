%% Nitrous Oxide (N2O) Tank, Line, & Sizing Script
clear; clc; 

% --- 1. SYSTEM REQUIREMENTS (USER INPUTS) ---
target_thrust = 500;       % Newtons
burn_time = 10;            % Seconds
Isp = 200;                 % Seconds
OF_ratio = 4.0;            % Oxidizer to Fuel Ratio
tank_pressure_psi = 850;   % Target pressure in the N2O tank
safety_factor_vol = 1.15;  % 15% extra volume for ullage/safety

% Pressurant Inputs
source_pressure_psi = 2200; % Standard Nitrogen K-Bottle Pressure
gas_safety_factor = 1.5;    % HIGH safety factor for gas cooling (Isentropic expansion)

% Constants
g0 = 9.81;                  % m/s^2
rho_N2O_liq = 745;          % kg/m^3 (Approx liquid density)

% --- 2. MASS CALCULATIONS ---
total_mass_flow = target_thrust / (Isp * g0); % kg/s
mdot_ox = total_mass_flow * (OF_ratio / (OF_ratio + 1)); % kg/s
total_ox_mass = mdot_ox * burn_time; % kg

fprintf('--- FLUID REQUIREMENTS ---\n');
fprintf('Total Oxidizer Mass Required: %.2f kg\n', total_ox_mass);

% --- 3. RUN TANK SIZING ---
vol_liq_m3 = total_ox_mass / rho_N2O_liq; % m^3
total_tank_vol_m3 = vol_liq_m3 * safety_factor_vol; 
total_tank_vol_L = total_tank_vol_m3 * 1000; 

fprintf('Run Tank Volume: %.2f Liters\n', total_tank_vol_L);

% --- 4. LINE SIZING (LIQUID SIDE) ---
max_velocity = 15; % m/s limit
vol_flow_rate = mdot_ox / rho_N2O_liq; % m^3/s
required_area = vol_flow_rate / max_velocity; % m^2
required_ID_mm = sqrt((4 * required_area) / pi) * 1000;

fprintf('Min Liquid Line ID: %.2f mm\n', required_ID_mm);

% --- 5. PRESSURANT (K-BOTTLE) SIZING ---

% Pressure Conversions
P_source = source_pressure_psi * 6894.76; % Pa
P_tank   = tank_pressure_psi * 6894.76;   % Pa
P_residual = P_tank + (200 * 6894.76);    % We assume we can't drain bottle below Tank Pressure + 200psi overhead

% Usable Pressure Swing in the K-Bottle
delta_P_usable = P_source - P_residual;

if delta_P_usable <= 0
    error('Source pressure is too low to pressurize this tank!');
end

req_supply_vol_m3 = (total_tank_vol_m3 * P_tank / delta_P_usable) * gas_safety_factor;
req_supply_vol_L = req_supply_vol_m3 * 1000;

fprintf('\n--- PRESSURANT SIZING ---\n');
fprintf('Required Pressurant Gas Volume (at %.0f psi): %.2f Liters\n', source_pressure_psi, req_supply_vol_L);

k_bottle_vol_L = 49.0; % Standard water volume of a K cylinder
num_bottles = req_supply_vol_L / k_bottle_vol_L;

fprintf('Standard K-Bottle Capacity: ~49 Liters\n');
fprintf('Bottles Required: %.2f K-Bottles\n', num_bottles);

if num_bottles < 1.0
    fprintf('RESULT: ONE K-Bottle is sufficient.\n');
else
    fprintf('RESULT: You need MULTIPLE bottles or a larger bank.\n');
end