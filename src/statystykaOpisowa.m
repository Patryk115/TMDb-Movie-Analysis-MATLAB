%% Wczytanie danych
sciezka_f = fullfile('data', 'f.xlsx');
f = readmatrix(sciezka_f);

sg = f(:,1); % średnia głosów
lg = f(:,2); % liczba głosów
p = f(:,4); % przychód
cz = f(:,5); % czas trwania
b = f(:,6); % budżet
pop = f(:,8); % popularność

%% Grupowanie

% Tworzymy macierz X ze wszystkich zmiennych
X = [sg, lg, p, cz, b, pop];

subsetX = X(:, [1, 2, 6]);

% Usunięcie ewentualnych pozostałych wierszy z NaN
idx_valid = all(~isnan(subsetX), 2);
subsetX = subsetX(idx_valid, :);

% NORMALIZACJA: Bardzo ważna przy grupowaniu, gdy dane mają różne skale
subsetX_norm = zscore(subsetX);

num_rows = size(subsetX_norm, 1);
k = 3; % Liczba klastrów

% Dendrogram
Z = linkage(subsetX_norm, 'ward');
figure;
dendrogram(Z)
title('{\bf Dendrogram hierarchicznego grupowania}')

% Gaussian Mixture Model (GMM)
GMModel = fitgmdist(subsetX_norm, k, 'RegularizationValue', 0.1); 
y = cluster(GMModel, subsetX_norm); 

figure;
gscatter(subsetX(:, 1), subsetX(:, 2), y);  
title('{\bf Podział na klastry (GMM)}');
xlabel('Ocena (sg)');
ylabel('Liczba głosów (lg)');

figure;
scatter3(subsetX(:,1), subsetX(:,2), subsetX(:,3), 15, y, 'filled')
title('{\bf Grupowanie Mieszaniny Gaussa (Widok 3D)}')
xlabel('Ocena')
ylabel('Liczba głosów')
zlabel('Popularność')
colorbar;

% K-Średnie (Manhattan)
idxKMeansManhattan = kmeans(subsetX_norm, k, 'distance', 'cityblock', 'start', 'plus');

disp('Wyniki k-średnich z odległością Manhattan:');
tabulate(idxKMeansManhattan)

figure;
silhouette(subsetX_norm, idxKMeansManhattan, 'cityblock')
title('{\bf Wykres sylwetki dla k-średnich (Manhattan)}')

dataWithClusters = [subsetX, idxKMeansManhattan];

for i = 1:k
    clusterData = dataWithClusters(dataWithClusters(:, end) == i, :);
    if ~isempty(clusterData)
        centroid = mean(clusterData(:, 1:end-1), 1);
        fprintf('Klaster %d:\n', i);
        fprintf('Średnia Ocena: %.2f, Śr. Liczba Głosów: %.0f, Śr. Popularność: %.2f\n', centroid);
        fprintf('Liczba obserwacji: %d\n\n', size(clusterData, 1));
    end
end

figure;
variables = {'Ocena', 'Liczba głosów', 'Popularność'};
numVars = length(variables);
for j = 1:numVars
    subplot(1, numVars, j);
    boxplot(subsetX(:, j), idxKMeansManhattan);
    title(sprintf('Boxplot: %s', variables{j}));
    xlabel('Klaster');
    ylabel(variables{j});
end