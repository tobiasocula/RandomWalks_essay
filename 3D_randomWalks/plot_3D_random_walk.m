function plot_3D_random_walk(all_x, all_y, all_z)

% Bepaal maximum en minimum x-, y- en z-waarde voor alle stappen in alle paden
max_x = max(max(all_x));
max_y = max(max(all_y));
max_z = max(max(all_z));
min_x = min(min(all_x));
min_y = min(min(all_y));
min_z = min(min(all_z));

% Aantal paden
k = length(all_x(:,1));

% Loop door alle paden
for j = 1:k

    % x-, y- en z-waarden voor huidig pad
    x = all_x(j,:);
    y = all_y(j,:);
    z = all_z(j,:);

    % Huidig pad plotten
    plot3(x, y, z)

    % Juiste verhouding voor de as kiezen
    axis([-10+min_x 10+max_x -10+min_y 10+max_y])

    hold on
end

end