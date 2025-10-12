% Voorbeeld simpele 3D random walk (discrete stappen)

% Stel aantal stappen per pad (n) en aantal paden (k) in
n = 20000;
k = 500;

% Stel waarden in voor p, q en r
p = 0.60;
q = 0.50;
r = 0.45;

[x,y,z] = simple_3D_random_walk_discrete(n,k,p,q,r);
plot_3D_random_walk(x,y,z);