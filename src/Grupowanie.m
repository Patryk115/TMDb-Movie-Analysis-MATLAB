%% Wczytanie danych
sg = f(:,1); % średnia głosów
lg = f(:,2); % liczba głosów
p = f(:,4); % przychód
cz = f(:,5); % czas trwania
b = f(:,6); % budżet
pop = f(:,8); % popularność

%% Grupowanie

X = [sg, lg, p, cz, b, pop];


subsetX = X(:, [2, 3, 5]);

Z = linkage(subsetX, 'ward');
figure;
dendrogram(Z)
title('{\bf Dendrogram hierarchicznego grupowania}')




GMModel = fitgmdist(subsetX, 6, 'RegularizationValue', 0.1); 
y = cluster(GMModel, subsetX); 


figure;
h = gscatter(subsetX(:, 1), subsetX(:, 2), y);  
hold on


gmPDF = @(x, y) arrayfun(@(x0, y0) pdf(GMModel, [x0 y0]), x, y);
g = gca;

figure;
scatter(subsetX(:,1), subsetX(:,2), 10, y, 'filled')
title('{\bf Wykres grupowania mieszaniny Gaussa}')
xlabel('Liczba głosów')
ylabel('Przychód')
colorbar;


k = 6; 


idxKMeansManhattan = kmeans(subsetX, k, 'distance', 'cityblock', 'start', 'plus');

disp('Wyniki k-średnich z odległością Manhattan:');
tabulate(idxKMeansManhattan)


figure;
silhouette(subsetX, idxKMeansManhattan, 'cityblock')
title('{\bf Wykres sylwetki dla k-średnich z odległością Manhattan}')


dataWithClusters = [subsetX, idxKMeansManhattan];

for i = 1:k
    clusterData = dataWithClusters(dataWithClusters(:, end) == i, :);
    centroid = mean(clusterData(:, 1:end-1), 1);
    fprintf('Klaster %d:\n', i);
    fprintf('Centroid: %.4f %.4f %.4f\n', centroid);
    fprintf('Liczba obserwacji: %d\n\n', size(clusterData, 1));
end


figure;
variables = {'Liczba głosów', 'Przychód', 'Budżet'};
numVars = length(variables);
for j = 1:numVars
    subplot(1, numVars, j);
    boxplot(subsetX(:, j), idxKMeansManhattan);
    title(sprintf('Boxplot dla zmiennej %d', j));
    xlabel('Klaster');
    ylabel(variables{j});
end