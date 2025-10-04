% Voorbeeld simpele 1D random walk (discrete stappen)

% Stel aantal stappen per pad (n) en aantal paden (k) in
n = 1000;
k = 100;

% Stel waarden in voor p
p = 0.60;

result = simple_1D_random_walk_discrete(n,k,p);
plot_1D_random_walk(result);