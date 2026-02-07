clc
close all
clear

% P                 Pressure                            (psi)
% r                 Radius of inside of Tank            (in)
% t                 Wall Thicknss                       (in)
% N                 Number of Bolts
% d_bolt_minor      Smallest Diameter of Bolt Threads   (in)
% MEOP              Max NO2 Tank Pressure               (psi)

P = 1100;
r = 5;
t = .125 ;
N = 10;
d_bolt_minor = .25;
MEOP =1100 ;

% Convert in to meters
r = r*0.0254;
t = t*0.0254;
d_bolt_minor = d_bolt_minor*0.254;

% Convert psi to Pa
P = P*6894.76;
MEOP = MEOP*6894.76;

% Hoop Stress in a Cylindrical Thin-Walled Pressure Vessel
hoop_stress = (P*r)/t;

disp(['Hoop Stress: ', num2str(hoop_stress)]);

% Axial Stress
Axial_Stress = (P*r*2)/(4*t);

disp(['Axial Stress: ', num2str(Axial_Stress)]);
% Bolt Shear Stress
shear_bolt_stress = ((pi/4) * (r*2).^2 * MEOP)/((N * pi/4) * d_bolt_minor ^2);

disp(['Shear Bolt Stress: ', num2str(shear_bolt_stress)]);