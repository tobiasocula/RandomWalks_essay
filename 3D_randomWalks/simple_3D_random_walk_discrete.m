function [all_x, all_y, all_z] = simple_3D_random_walk_discrete(n,k,p,q,r)

% Gaat alle x-, y- en z-waarden bevatten voor alle paden
all_x = zeros(k,n+1);
all_y = zeros(k,n+1);
all_z = zeros(k,n+1);

% Door alle verschillende paden gaan
for j = 1:k

    % Gaat x-, y- en z-waarden opslaan voor huidig pad
    x = zeros(1,n+1);
    y = zeros(1,n+1);
    z = zeros(1,n+1);

    % Per pad, door alle stappen gaan
    for i = 1:n

        % choice_x bevat kans om naar rechts te gaan (x-as)
        % choice_y bevat kans om naar boven te gaan (y-as)
        % choice_z bevat kans om naar acther te gaan (z-as)
        choice_x = rand(1);
        choice_y = rand(1);
        choice_z = rand(1);

        if choice_x <= p
            % Naar rechts bewegen op x-as
            x(i+1) = x(i) + 1;
        else
            % Naar links bewegen op x-as
            x(i+1) = x(i) - 1;
        end

        if choice_y <= q
            % Naar boven bewegen op y-as
            y(i+1) = y(i) + 1;
        else
            % Naar beneden bewegen op y-as
            y(i+1) = y(i) - 1;
        end

        if choice_z <= r
            % Naar achter bewegen op z-as
            z(i+1) = z(i) + 1;
        else
            % Naar voren bewegen op z-as
            z(i+1) = z(i) - 1;
        end

    end
    % Rij j bevat het pad voor wandelaar j
    all_x(j,:) = x;
    all_y(j,:) = y;
    all_z(j,:) = z;

end