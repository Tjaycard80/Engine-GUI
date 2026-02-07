%%Pipe Diameter Calc
%%Landon Peabody

clear; clc; close all

%Inputs
Mdot_Eth= .5; %massflow ethanol [kg/s]
Mdot_Nit =1;%massflow nitrous [kg/s]

rho_Nit = 750; % nitrous density [kg/m^3]
rho_Eth = 789.24; %ethanol density [kg/m^3]

Vmin= 0; %min velocity [m/s]
Vmax= 15; %max velocity [m/s]
Npoints= 400; %points in sweep

%velocity sweep

V=linspace(Vmin,Vmax, Npoints);

%Diameter calculations

D_Nit =sqrt((4*Mdot_Nit./(pi*rho_Nit.*V)))*1000/25.4;
D_Eth =sqrt((4*Mdot_Eth./(pi*rho_Eth.*V)))*1000/25.4;

%plotting

figure;
h1=plot(V,D_Nit,'LineWidth',2); hold on
h2=plot(V,D_Eth,'LineWidth',2); 
grid on;
yline(0.25,'--','1/4 in','LabelHorizontalAlignment','left','LabelVerticalAlignment','bottom');
yline(0.50,'--','1/2 in','LabelHorizontalAlignment','left','LabelVerticalAlignment','bottom');
yline(0.75,'--','3/4 in','LabelHorizontalAlignment','left','LabelVerticalAlignment','bottom');

xlabel('Velocity(m/s)');
ylabel('Required Inner D (in)');
title('Pipe Inner D vs Velocity');

idx = round(0.85*numel(V));


id=round(0.80*numel(V));
text(V(idx),D_Nit(idx), 'Nitrous','FontSize',10,'Color',h1.Color);
text(V(idx),D_Eth(idx), 'Ethanol','FontSize',10,'Color',h2.Color);