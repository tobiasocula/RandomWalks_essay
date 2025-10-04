function [paths, p_returned] = simple_1D_rw_return(n_walks, max_steps)

% initialiseer aantal teruggekomen wandelaars
n_returned = 0;

% paths: matrix waarbij de rijen overeenkomen met het pad voor één
% wandelaar
paths = zeros(n_walks, max_steps+1);

% loop doorheen alle te genereren walks
for j=1:n_walks

    % houdt posities bij voor huidige wandelaar
    current_walker_locations = zeros(1,max_steps+1);

    % houdt aantal stappen bij voor huidige wandelaar
    current_walker_n_steps = 0;

    % variabele die bepaalt of wandelaar toegevoegd wordt
    % om zijn pad te plotten
    % (we plotten enkel de paden die nooit teruggekomen zijn)
    to_add = true;

    % ga tot maximum aantal toegelaten stappen
    for k=2:max_steps+1

        % 50% kans om naar rechts/links te gaan
        if rand() <= 0.50
            current_walker_locations(k) = current_walker_locations(k-1) + 1;
        else
            current_walker_locations(k) = current_walker_locations(k-1) - 1;
        end
        % +1 stap gezet
        current_walker_n_steps = current_walker_n_steps + 1;

        % indien wandelaar terug is gekomen naar 0, break uit de lus
        if current_walker_locations(k) == 0
            n_returned = n_returned + 1;
            to_add = false;
            break
        end
    end

    if to_add
        % zet j-de rij van 'paths' op afgelegde stappen van huidige wandelaar
        paths(j,:) = current_walker_locations;
    end

end

% percentage teruggekeerde wandelaars
p_returned = n_returned / n_walks * 100;

end