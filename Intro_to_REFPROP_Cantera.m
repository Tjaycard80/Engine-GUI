% Intro to Cantera & MATLAB

clc, clear, close all;

% REFPROP Set-up / Testing

% First input is the desired property, and next two are known input 
% properties used to define the fluid's state - last input is the fluid's
% name (i.e. N2O, Propane, water, etc)

% Find the saturation pressure of nitrous oxide and propane at 300 Kelvin.
% These pressures will be the same regardless of the value of Q, since
% saturation pressure is constant at constant temperature during a phase
% change. The mere fact that quality is being entered tells REFPROP that we
% are at saturation!
P1 = refpropm('P','T',300,'Q',0,'N2O');
fprintf("The saturation pressure of Nitrous Oxide at the given temperature is %.2f MPa.\n", P1/1e3)

P2 = refpropm('P','T',300,'Q',0,'Propane');
fprintf("The saturation pressure of Propane at the given temperature is %.2f MPa.\n", P2/1e3)

% Likewise, we can use properties like temperature and pressure to find
% some third property, such as density

% We are forcibly setting the pressure above saturation pressure
D_liquid = refpropm('D','T',300,'P',P1*1.5,'N2O');

% We are forcibly setting the pressure below saturation pressure
D_vapor = refpropm('D','T',300,'P',P1*0.5,'N2O');

fprintf("Liquid and vapor densities are %.3f kg/m^3 and %.3f kg/m^3 at the given input conditions.\n", D_liquid, D_vapor)

% % Cantera Set-up / Testing

% Initialize with yaml file
gas = Solution('KXRBiProp.yaml');

% Defining the gas mixture before combustion. Y means we are giving it mass
% fractions, but X would be molar fractions
Y = sprintf('C3H8:1, N2O:%f', 5);

% Describing the initial pressure and temperature of the gas. Use ambient
% temperature but do NOT use ambient pressure - use chamber pressure
set(gas, 'P', 3e6, 'T', 300, 'Y', Y);

% We can pull gas properties of our mixture before combustion
% Example:
Reactant_Enthalpy = enthalpy_mass(gas); % J/kg from some reference state
% Note that this will be the same as product enthalpy since we assume
% steady, adiabatic flow with no boundary work and therefore total enthalpy
% (sum of chemical and thermal contributions) is conserved

% Enforce combustion reaction - Gibb's free energy minimized - enthalpy and
% pressure held constant
equilibrate(gas, 'HP');

% Pull exhaust gas properties
Tc = temperature(gas); % Outputs flame temperature in Kelvin
fprintf("\nThe adiabatic flame temperature of the given mixture is %.0f °C.\n\n", Tc-273.15)