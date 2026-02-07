clear; close all; clc;

% Oxidizer = Nitrous
% Fuel = Ethanol

% mass flow rates

ox_flow = 1.5;   % kg
fuel_flow = .5; % kg

% burn time

burn_t = 5;      % seconds

% Tank Radius
radius = 5d *0.0204; % m

% required masses
ox_mass = ox_flow * burn_t;     % kg
fuel_mass = fuel_flow * burn_t; % kg

% densities at 30C

ox_density = 690;   % kg/m^3
fuel_density = 781; % kg/m^3

% ullage

ullage = 0.15;     % 7.5%

% Material of tanks - (6061 - T6 Aluminium)
yield_stress = 276e6;     % Pa
SF = 2;                   % Safety Factor
allowable_stress = yield_stress / SF;

% Calculations

% Total Required Volume
ox_volume = ox_mass / ox_density;       % m^3
fuel_volume = fuel_mass / fuel_density; % m^3

% Volume including ullage
ox_total = ox_volume / (1-ullage);       % m^3
fuel_total = fuel_volume / (1 - ullage); % m^3

% Tank Heights
ox_height = ox_total / (pi * radius^2);     % m
fuel_height = fuel_total / (pi * radius^2); % m

% Pressure assuming 915psi (applicable to change)
ox_pressure = 915 * 6894.76;     % psi to Pa
fuel_pressure = 915 * 6894.76;   % psi to Pa


% Wall Thickness
% Formula using thin-walled assumption: Thickness = (pressure * radius) /
% allowable stress

ox_thickness = (ox_pressure * radius) / allowable_stress;
fuel_thickness = (fuel_pressure * radius) / allowable_stress;


% Outputs
fprintf("Fuel Tank Dimensions\n");
fprintf("Radius    = %.3f m\n", radius/.0204);
fprintf("Height    = %.3f m\n", fuel_height/.0204);
fprintf("Thickness = %.3f m\n", fuel_thickness/.0204);

fprintf("\nOxidizer Tank Dimensions\n");
fprintf("Radius    = %.3f m\n", radius/.0204);
fprintf("Height    = %.3f m\n", ox_height/.0204);
fprintf("Thickness = %.3f m\n", ox_thickness/.0204);
