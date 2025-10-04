function [all_x, all_y] = simple_2D_random_walk_continuous(n,k,p,q)

% Gaat alle x- en y-waarden bevatten voor alle paden
all_x = zeros(k,n+1);
all_y = zeros(k,n+1);

% Door alle verschillende paden gaan
for j = 1:k

    % Gaat x- en y-waarden opslaan voor huidig pad
    x = zeros(1,n+1);
    y = zeros(1,n+1);

    % Per pad, door alle stappen gaan
    for i = 1:n

        % Kies voor choice_x en choice_y getal tussen -1 en 1
        % prob_x en prob_y zijn de waarden waarmee we moeten
        % vergelijken (dus we moeten zeker weten dat deze waarden onder de
        % grafiek van de waarschijnlijkheidsfunctie liggen voor zowel de x
        % en y waarden). 
        choice_x = rand(1)*2-1;
        choice_y = rand(1)*2-1;
        prob_x = rand(1);
        prob_y = rand(1);

        % While loop zorgt ervoor dat prob_x en prob_y waarden wel degelijk
        % onder de grafiek van de waarschijnlijkheidsfunctie komen
        % te liggen
        while prob_x > 0.5 + 0.5*(2*p-1)*choice_x || prob_y > 0.5 + 0.5*(2*q-1)*choice_y
            choice_x = rand(1)*2-1;
            choice_y = rand(1)*2-1;
            prob_x = rand(1);
            prob_y = rand(1);
        end
        
        % Voeg gekozen waarde toe aan stappen (bepaal nieuwe stap)
        x(i+1) = x(i) + choice_x;
        y(i+1) = y(i) + choice_y;

    end

    % Rij j bevat het pad voor wandelaar j (voor beide de x- en y-waarden)
    all_x(j,:) = x;
    all_y(j,:) = y;
end
end