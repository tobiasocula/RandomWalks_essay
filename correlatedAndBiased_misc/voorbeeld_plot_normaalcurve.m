% Voorbeeld van het plotten van de verdeling van de eindstappen van een
% random walk
% Kies eerst n (aantal stappen), dit moet groot genoeg zijn
% Kies k (aantal wandelaars), dit moet ook groot genoeg zijn
% Kies dan de kansverdeling p
% Men kan zien dat het gemiddelde van de normaalcurve overeenkomt met
% (2p-1)*n (in dit geval dus 500).

% Dit programma werkt uiteraard ook voor continue random walks (vervang
% simpelweg de naam van de random-walkfunctie naar 'continuous').

n = 1000;
k = 500;
p = 0.75;

paths = simple_1D_random_walk_discrete(n,k,p);
plot_curve_1D_random_walk(paths);