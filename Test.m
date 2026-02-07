clc; clear; close all

% x-axis: total mass flow (choose range that makes sense for your problem)
mdot_tot = linspace(0, 1, 400);   % [kg/s] (example)

% Curves to plot
phi_list = [0.9 1.0 1.1];

% --- Pick a saturating curve shape ---
% Generic saturating function: A = Amax(phi) * (1 - exp(-k(phi)*mdot))
Amax0 = 1.0;      % baseline asymptote (scale)
k0    = 4.0;      % how fast it approaches the asymptote

figure; hold on; grid on; box on

for phi = phi_list

    % Option 1: phi changes the asymptote (higher phi => higher curve)
    Amax = Amax0 * phi;

    % Option 2: phi changes the "rise rate" too (optional)
    k = k0 * phi;   % comment this line out if you want same shape, just shifted

    % Saturating curve
    A = Amax .* (1 - exp(-k .* mdot_tot));

    plot(mdot_tot, A, 'LineWidth', 2, 'DisplayName', sprintf('\\phi = %.1f', phi));
end

xlabel('\dot{m}_{tot}')
ylabel('A')
legend('Location','southeast')
title('A vs \dot{m}_{tot} for different \phi')

% Optional: annotate the relationship shown in your pic
% \dot{m}_{tot} = \dot{m}_F + \dot{m}_{N2O}
text(0.55*max(mdot_tot), 0.1, '\dot{m}_{tot} = \dot{m}_F + \dot{m}_{N_2O}', ...
    'FontSize', 11)
