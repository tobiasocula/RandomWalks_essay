% Voorbeeld simpele 3D random walk, waarbij we de wandelaar steeds
% laten terugkomen naar het startpunt
% Hierbij is p = q = r = 0.50 dus is de kans even groot om naar rechts
% of naar links te gaan op de x-as en even groot om naar boven of onder te
% gaan op de y-as, en om naar achter of voor te gaan op de z-as

% bepaal aantal paden om te genereren en maximum aantal stappen om te mogen
% afleggen
n_walks = 150;
max_steps = 100;

[x_steps, y_steps, z_steps, p_returned] = simple_3D_rw_return(n_walks, max_steps);
% bekijk percentage aantal teruggekomen wandelaars
p_returned

% plot paden die niet terug zijn gekomen
plot_3D_random_walk(x_steps, y_steps, z_steps);