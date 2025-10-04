% Voorbeeld simpele 1D random walk (continue stappen)

% Stel aantal stappen per pad (n) en aantal paden (k) in
n = 1000;
k = 100;

% Stel waarden in voor p
p = 0.50;

result = simple_1D_random_walk_continuous(n,k,p);
plot_1D_random_walk(result);