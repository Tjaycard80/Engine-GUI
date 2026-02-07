clc 
close all
clear

% P         Pressure                            (psi)                                         
% T         Temperature                         (Kelvin)
% R         Specific Gas Constant               (J/kg*K)
% k         Specific Heat Ratio of Nitrogen Gas (Unitless)
% d         Diameter of the tube                (meters) 
% A         Throat Area                         (meters^2)    
% mdot      Mass Flow Rate                      (kg/s)


P=1000;
P_N2 = 1000* 6.89476;
T = 300;
R = 296.8;
k = 1.4;
FO_stoich = 5;
phi=linspace(0.3,1.2 , 100);

%Create mass flow arrays 
mdot = linspace(0, 4, 100);
mdot_fuel = mdot.*phi.*FO_stoich;


%calculate rho
rho_ox = refpropm('D','T',300,'P',6900,'N2O.FLD');
rho_fuel = refpropm('D','T',300,'P',6900,'ETHANOL.FLD');
rho_N2 = refpropm('D','T',300,'P',P_N2,'NITROGEN.FLD');

[Phi, Mdot] = meshgrid(phi, mdot);

%calculate nitrogen mass flow
mdot_N2 = rho_N2 .* Mdot .*( Phi*FO_stoich./rho_fuel + 1./rho_ox );

%convert to Pa
P=P*6894.76;


A = mdot_N2.*sqrt(T)./P * sqrt(R./k) * ((k+1)/2)^((k+1)/(2*(k-1)));
A=A.*1550.003;
d = sqrt(4.*A./pi);

figure();
hold on 
[C,h]=contour(Mdot,d,Phi,10,'LabelSpacing',1e6);
clabel(C, h, 'manual')
cb=colorbar;
cb.Label.String='Phi'
% xline(1.5, 'r', 'LineWidth', 1)
% yline(.41, 'r', 'LineWidth', 1)
xlabel('Total mass flow')
ylabel('Inner Diameter')


































