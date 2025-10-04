function plot_1D_random_walk(paths)

% De maximale en minimale waarde (positie) over alle paden en posities
maxval = max(max(paths));
minval = min(min(paths));

n = length(paths(1,:)); % Lengte pad
k = length(paths(:,1)); % Aantal paden

% Alle paden plotten
for s = 1:k

    % Pad s plotten
    plot(0:1:n-1, paths(s,:))

    % Juiste schaal van as kiezen
    axis([0 n+1 -10+minval 10+maxval]);
    
    hold on
end
end