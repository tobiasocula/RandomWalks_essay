function plot_2D_random_walk(all_x, all_y)

% Bepaal maximum en minimum x- en y-waarde voor alle stappen in alle paden
max_x = max(max(all_x));
max_y = max(max(all_y));
min_x = min(min(all_x));
min_y = min(min(all_y));

% Aantal paden
k = length(all_x(:,1));

% Loop door alle paden
for j = 1:k

    % x- en y-waarden voor huidig pad
    x = all_x(j,:);
    y = all_y(j,:);

    % Huidig pad plotten
    plot(x, y, LineWidth=1);

    % Juiste verhouding voor de as kiezen
    axis([-10+min_x 10+max_x -10+min_y 10+max_y])

    hold on
end