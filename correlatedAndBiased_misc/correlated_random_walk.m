function [all_x_values, all_y_values] = correlated_random_walk(n,k,sigma)

% Gaat alle x- en y-waarden van alle paden bevatten
all_x_values = zeros(k,n+1);
all_y_values = zeros(k,n+1);

% Door alle verschillende paden gaan
for j = 1:k

    % Starthoek per pad (willekeurig tussen 0 en 2pi)
    angle = rand(1)*2*pi;

    % De x- en y-waarden voor het huidig pad
    x_values = zeros(1,n+1);
    y_values = zeros(1,n+1);

    % Per pad, door alle stappen gaan
    for i = 1:n

        % Bepaal de hoek dat de wandelaar gaat nemen, door een normaal
        % verdeelde waarde te kiezen met mu (gemiddelde) van 'angle' (=
        % vorige hoek) en standaardafwijking sigma
        % Begrens hoek tussen 0 en 2pi
        angle = mod(normrnd(angle, sigma), 2*pi);

        % Bepaal volgende x- en y-waarde door de vorige waarde op te tellen
        % met respectievelijk de cos en sin van de gekozen hoek
        x_values(i+1) = x_values(i) + cos(angle);
        y_values(i+1) = y_values(i) + sin(angle);
    end

    % Huidig gemaakte pad toevoegen aan de eindverzameling
    all_x_values(j,:) = x_values;
    all_y_values(j,:) = y_values;
end
end