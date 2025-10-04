% Voorbeeld simpele 1D random walk, waarbij we de wandelaar steeds
% laten terugkomen naar het startpunt
% Hierbij is p = 0.50 dus is de kans even groot om naar rechts
% of naar links te gaan

% bepaal aantal paden om te genereren en maximum aantal stappen om te mogen
% afleggen
n_walks = 500;
max_steps = 1000;

[paths, p_returned] = simple_1D_rw_return(n_walks, max_steps);
p_returned

% plot paden die niet terug zijn gekomen
plot_1D_random_walk(paths);