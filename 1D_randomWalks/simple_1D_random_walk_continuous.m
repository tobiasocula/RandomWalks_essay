function result = simple_1D_random_walk_continuous(n,k,p)

% Resultaat bevat alle stappen (kolommen) voor alle paden (rijen)
result = zeros(k,n+1);

% Door alle verschillende paden gaan
for j = 1:k

    path = zeros(1,n);

    % Per pad, door alle stappen gaan
    for i = 1:n
          
        % Kies willekeurige waarde voor x tussen 0 en 1
        % en ook voor y tussen -1 en 1
        rand_y = rand(1);
        rand_x = rand(1)*2-1;

        % In de while loop zorgen we ervoor dat de y-waarde in het juiste
        % gebied ligt gedefinieerd door de waarschijnlijkheidsfunctie (deze
        % moet onder de grafiek liggen)
        while rand_y > 0.5 + 0.5*(2*p-1)*rand_x
            
            rand_x = rand(1)*2-1;
            rand_y = rand(1);
        
        end

        % Bepaal volgende stap op pad (continue waarde plus vorige stap)
        path(i+1) = path(i) + rand_x;
    end
    % Rij j bevat het pad voor wandelaar j
    result(j,:) = path;
end
end
