function paths = simple_1D_random_walk_discrete(n,k,p)

% Resultaat bevat alle stappen (kolommen) voor alle paden (rijen)
paths = zeros(k,n+1);

% Door alle verschillende paden gaan
for j = 1:k

    % Gaat posities van huidig pad bevatten
    path = zeros(1,n);

    % Per pad, door alle stappen gaan
    for i = 1:n

        % Float tussen 0 en 1
        choice = rand(1);

        % p kans op rechts en 1-p kans op links
        if choice < p
            path(i+1) = path(i) + 1; 
        else
            path(i+1) = path(i) - 1;
        end
    end

    % Rij j bevat het pad voor wandelaar j
    paths(j,:) = path;
end
end
