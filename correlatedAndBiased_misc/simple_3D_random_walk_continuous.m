function [all_x, all_y, all_z] = simple_3D_random_walk_continuous(n,k,p,q,r)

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

        % aan te passen

        % Kies voor choice_x, choice_y en choice_z getal tussen -1 en 1
        % prob_x, prob_y en prob_z zijn de waarden waarmee we moeten
        % vergelijken (dus we moeten zeker weten dat deze waarden onder de
        % grafiek van de waarschijnlijkheidsfunctie liggen voor zowel de x,
        % y en z waarden). 
        choice_x = rand(1)*2-1;
        choice_y = rand(1)*2-1;
        choice_z = rand(1)*2-1;
        prob_x = rand(1);
        prob_y = rand(1);
        prob_z = rand(1);

        % While loop zorgt ervoor dat prob_x, prob_y en prob_z waarden wel degelijk
        % onder de grafiek van de waarschijnlijkheidsfunctie komen
        % te liggen
        while ...
            prob_x > 0.5 + 0.5*(2*p-1)*choice_x ...
            || prob_y > 0.5 + 0.5*(2*q-1)*choice_y ...
            || prob_z > 0.5 + 0.5*(2*r-1)*choice_z

            choice_x = rand(1)*2-1;
            choice_y = rand(1)*2-1;
            choice_z = rand(1)*2-1;
            prob_x = rand(1);
            prob_y = rand(1);
            prob_z = rand(1);
        end

        % Voeg gekozen waarde toe aan stappen (bepaal nieuwe stap)
        x(i+1) = x(i) + choice_x;
        y(i+1) = y(i) + choice_y;
        z(i+1) = z(i) + choice_z;

    end
    % Rij j bevat het pad voor wandelaar j (voor x, y en z waarden)
    all_x(j,:) = x;
    all_y(j,:) = y;
    all_z(j,:) = z;

end

