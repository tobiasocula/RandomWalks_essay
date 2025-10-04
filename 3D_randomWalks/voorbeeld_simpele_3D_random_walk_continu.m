% Voorbeeld simpele 3D random walk (continue stappen)

% Stel aantal stappen per pad (n) en aantal paden (k) in
n = 1000;
k = 10;

% Stel waarden in voor p, q en r
p = 0.60;
q = 0.50;
r = 0.45;

[x,y,z] = simple_3D_random_walk_continuous(n,k,p,q,r);
plot_3D_random_walk(x,y,z),