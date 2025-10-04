% Voorbeeld van correlated random walk

% Bepaal aantal stappen per pad (n) en aantal paden (k)
n = 1000;
k = 10;

% Bepaal standaardafwijking
sigma = 0.2;

[x,y] = correlated_random_walk(n,k,sigma);
plot_2D_random_walk(x,y);