function plot_curve_1D_random_walk(paths)
% x bevat de eindposities van alle paden
x = paths(:,end);

% Histcounts maakt een partitie van de x-waarden en geeft
% de randen (edges) van de 'bins' en het aantal waarden van x
% binnenin de randen terug
% We kiezen hier voor 'Normalization = pdf' omdat we een normaalverdeling
% willen
[counts, edges] = histcounts(x, 'Normalization', 'pdf');

% Dit rekent de centers (= midden) uit voor alle bins
centers = (edges(1:end-1) + edges(2:end)) / 2;

% Reken standaardafwijking en gemiddelde uit en bepaal het bereik van x (de linspace
% functie geeft een reeks terug met 'length(x)' waarden tussen 'min(x)' en
% 'max(x)')
sigma = std(x);
mu = mean(x);
x_range = linspace(min(x), max(x), length(x));

% normpdf genereert de waarschijnlijkheidsdichtheidsfunctie voor de
% normaalverdeling
pdf = normpdf(x_range, mu, sigma);

% Dit maakt het 'figure' aan om de barchart en de grafiek tegelijk te
% kunnen plotten
figure;

% Staafdiagram plotten
bar(centers, counts);
hold on;

% Grafiek van de normaalverdeling plotten met lijnbreedte 3
plot(x_range, pdf, 'LineWidth', 3);