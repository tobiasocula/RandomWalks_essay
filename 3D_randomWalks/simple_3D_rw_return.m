function [paths_x, paths_y, paths_z, p_returned] = ...
    simple_3D_rw_return(n_walks, max_steps)

% initialiseer aantal teruggekomen wandelaars
n_returned = 0;

% paths_x: matrix waarbij de rijen overeenkomen met het pad voor één
% wandelaar (x-posities)
% paths_y: matrix waarbij de rijen overeenkomen met het pad voor één
% wandelaar (y-posities)
% paths_z: matrix waarbij de rijen overeenkomen met het pad voor één
% wandelaar (z-posities)

paths_x = zeros(n_walks, max_steps+1);
paths_y = zeros(n_walks, max_steps+1);
paths_z = zeros(n_walks, max_steps+1);

% loop doorheen alle te genereren walk
for j=1:n_walks

    % houdt posities bij voor huidige wandelaar (x- en y-posities)
    current_walker_locations_x = zeros(1,max_steps+1);
    current_walker_locations_y = zeros(1,max_steps+1);
    current_walker_locations_z = zeros(1,max_steps+1);

    % houdt aantal stappen bij voor huidige wandelaar
    current_walker_n_steps = 0;

    % initialiseer to_add variabele, wilt zeggen dat de wandelaar standaard
    % niet zal terugkomen naar startpunt
    to_add = true;

    % ga tot maximum aantal toegelaten stappen
    for k=2:max_steps+1

        % 50% kans om naar rechts/links te gaan
        if rand() <= 0.50
            current_walker_locations_x(k) = current_walker_locations_x(k-1) + 1;
        else
            current_walker_locations_x(k) = current_walker_locations_x(k-1) - 1;
        end

        % 50% kans om naar boven/onder te gaan
        if rand() <= 0.50
            current_walker_locations_y(k) = current_walker_locations_y(k-1) + 1;
        else
            current_walker_locations_y(k) = current_walker_locations_y(k-1) - 1;
        end

        % 50% kans om naar voor/achter te gaan
        if rand() <= 0.50
            current_walker_locations_z(k) = current_walker_locations_z(k-1) + 1;
        else
            current_walker_locations_z(k) = current_walker_locations_z(k-1) - 1;
        end

        % +1 stap gezet
        current_walker_n_steps = current_walker_n_steps + 1;

        % indien wandelaar terug is gekomen naar 0, break uit de lus
        if current_walker_locations_x(k) == 0 && ...
           current_walker_locations_y(k) == 0 && ...
           current_walker_locations_z(k) == 0
            n_returned = n_returned + 1;
            to_add = false;
            break
        end
    end

    if to_add
        % zet j-de rij van 'paths' op afgelegde stappen van huidige wandelaar
        paths_x(j,:) = current_walker_locations_x;
        paths_y(j,:) = current_walker_locations_y;
        paths_z(j,:) = current_walker_locations_z;
    end

end

% percentage teruggekeerde wandelaars
p_returned = n_returned / n_walks * 100;

end