% Voorbeeld simpele 2D random walk (discrete stappen)

% Stel aantal stappen per pad (n) en aantal paden (k) in
n = 1000;
k = 10;

% Stel waarden in voor p en q
p = 0.45;
q = 0.55;

[x,y] = simple_2D_random_walk_discrete(n,k,p,q);
plot_2D_random_walk(x,y),