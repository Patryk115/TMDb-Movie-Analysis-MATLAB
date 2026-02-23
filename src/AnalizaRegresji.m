%% Wczytanie danych

sg = f(:,1); % średnia głosów
lg = f(:,2); % liczba głosów
p = f(:,4); % przychód
cz = f(:,5); % czas trwania
b = f(:,6); % budżet
pop = f(:,8); % popularność

% Analiza regresji za pomocą fitlm
ds = dataset(lg,b,p);
lm = fitlm(ds,'linear')

%Wykresy plotResiduals
% figure('Position', [100, 100, 1200, 500]);
% 
% subplot(1,2,1);
% plotResiduals(lm, "probability");
% title('Probability Residuals');
% 
% subplot(1,2,2);
% plotResiduals(lm, "fitted");
% title('Fitted Residuals');
% 
% %Uzupełnienie projektu o macierz wykresów punktowych
% figure;
% x = [cz, sg, pop, lg, b];
% plotmatrix(x);
% 
% figure;
% dat = [cz, sg, pop, lg, b];
% plotmatrix(dat,p);
% 
% figure;
% parallelcoords(x);
% 
% figure;
% andrewsplot(x);
% box on;

% Współczynniki beta
% coefficients = lm.Coefficients;
% disp(coefficients);
% 
% beta_values = coefficients.Estimate;
% disp(beta_values);