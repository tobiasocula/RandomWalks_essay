% Voorbeeld van biased random walk

% Bepaal aantal stappen per pad (n) en aantal paden (k)
n = 1000;
k = 10;

% Bepaal eindbestemming (bias) van paden
dest_x = 500; % x-coordinaat
dest_y = 500; % y-coordinaat

% Bepaal standaardafwijking
sigma = 1.7;

[x,y] = biased_random_walk(n,k,dest_x,dest_y,sigma);
plot_2D_random_walk(x,y);