% Voorbeeld simpele 2D random walk (continue stappen)

% Stel aantal stappen per pad (n) en aantal paden (k) in
n = 1000;
k = 20;

% Stel waarden in voor p en q
p = 0.60;
q = 0.60;

[x,y] = simple_2D_random_walk_continuous(n,k,p,q);
plot_2D_random_walk(x,y);