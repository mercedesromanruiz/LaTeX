% AN2017-46    1200 V CoolSiC MOSFET: Trench technology essentials

% Fig2a - Typical output characteristics, Vgs, as a parameter, with Tj = 25ºC and Tj = 175ºC

% Importar Datos

load("DATOS_AN2017-46\SCATTERED DATA Typical output characteristics, VGS, as a parameter, with Tj = 25°C.mat");
x1 = tableData(:, 1);   x2 = tableData(:, 3);   x3 = tableData(:, 5);   x4 = tableData(:, 7);   x5 = tableData(:, 9);
y1 = tableData(:, 2);   y2 = tableData(:, 4);   y3 = tableData(:, 6);   y4 = tableData(:, 8);   y5 = tableData(:, 10);

clear tableData;

Vds = [x1; x2; x3; x4; x5]; % [V]
Ids = [y1; y2; y3; y4; y5]; % [A]
Tj = 25 * ones(length(Ids), 1); % [ºC]
Vgs = [ 7 * ones(length(x1), 1),
        10 * ones(length(x2), 1),
        13 * ones(length(x3), 1),
        15 * ones(length(x4), 1),
        17 * ones(length(x5), 1)]; % [V]

Fig2a = table(Tj, Vgs, Vds, Ids);

load("DATOS_AN2017-46\SCATTERED DATA Typical output characteristics, VGS, as a parameter, with Tj = 175°C.mat");

x1 = tableData(:, 1);   x2 = tableData(:, 3);   x3 = tableData(:, 5);   x4 = tableData(:, 7);   x5 = tableData(:, 9);
y1 = tableData(:, 2);   y2 = tableData(:, 4);   y3 = tableData(:, 6);   y4 = tableData(:, 8);   y5 = tableData(:, 10);

clear tableData;

Vds = [x1; x2; x3; x4; x5]; % [V]
Ids = [y1; y2; y3; y4; y5]; % [A]
Tj = 175 * ones(length(Ids), 1); % [ºC]
Vgs = [ 7 * ones(length(x1), 1),
    10 * ones(length(x2), 1),
    13 * ones(length(x3), 1),
    15 * ones(length(x4), 1),
    17 * ones(length(x5), 1)]; % [V]

aux = table(Tj, Vgs, Vds, Ids);
Fig2a = [Fig2a; aux];

% Tratar Datos

% Borrar todas aquellas filas con un NaN

Fig2a = rmmissing(Fig2a); 
% Ordenar por Vds y quitar las Vds repetidas promediando los valores de Ids que compartan Vds
Fig2a = groupsummary(Fig2a, {'Tj', 'Vgs', 'Vds'}, "mean", "Ids"); Fig2a = removevars(Fig2a, "GroupCount"); Fig2a = renamevars(Fig2a, "mean_Ids", "Ids");
% Forzar que todas las curvas pasen por el inicio Vds = 0 V, Ids = 0 A
tvPairs = unique(Fig2a(:, {'Tj', 'Vgs'}), 'rows');

zeroRows = tvPairs;
zeroRows.Vds = zeros(height(tvPairs), 1);
zeroRows.Ids = zeros(height(tvPairs), 1);
zeroRows = movevars(zeroRows, {'Vds', 'Ids'}, 'After', 'Vgs');
Fig2a(Fig2a.Vds == 0, :) = [];
Fig2a = [Fig2a; zeroRows];

Fig2a = sortrows(Fig2a, {'Tj', 'Vgs', 'Vds'});

% Eliminar todos los valores que están fuera del rango Vds = [0, 10] y Ids = [0, 60]

Fig2a = Fig2a(Fig2a.Vds >= 0 & Fig2a.Vds <= 10 & Fig2a.Ids >= 0 & Fig2a.Ids <= 60, :);

% Eliminar valores dispersos

Fig2a = sortrows(Fig2a, {'Tj', 'Vgs', 'Vds'});
[G, ~, ~] = findgroups(Fig2a.Tj, Fig2a.Vgs);

for k = 1:max(G)
    idx = (G == k);
    Fig2a.Ids(idx) = filloutliers(Fig2a.Ids(idx), 'nearest', 'movmedian', 5);
end

% Forzar que Ids crezca con Vds

[G, ~, ~] = findgroups(Fig2a.Tj, Fig2a.Vgs);
for k = 1:max(G)
    idx = (G == k);
    Fig2a.Ids(idx) = cummax(Fig2a.Ids(idx));
end

% Representar Datos

figure;

hold on;
grid on; xlim([0, 10]); ylim([0, 60]);
title('Typical output characteristics, V_{GS}, as a parameter, with T_j = 25ºC and T_j = 175ºC')
xlabel('V_{DS} [V]'); ylabel('I_{DS} [A]');

[G, tjGroup, vgsGroup] = findgroups(Fig2a.Tj, Fig2a.Vgs);

for k = 1:max(G)
    idx = G == k;
    data = sortrows(Fig2a(idx, :), 'Vds');

    if tjGroup(k) == 25
        plot(data.Vds, data.Ids, 'k-');
    elseif tjGroup(k) == 175
        plot(data.Vds, data.Ids, 'r--');
    end
end

hold off;
clearvars -except Fig*;

% Fig 2b -  Typical on-resistance vs. junction temperature, IDS as parameter (VGS = 15 V) 

load("DATOS_AN2017-46\SCATTERED DATA Typical on-resistance vs junction temperature, IDS as parameter (VGS = 15 V).mat");

x1 = tableData(:, 1);   x2 = tableData(:, 3);
y1 = tableData(:, 2);   y2 = tableData(:, 4);

clear tableData;

Tj = [x1; x2]; % [ºC]
Rds_on = [y1; y2]; % [Ohm]
Vgs = 15 * ones(length(Tj), 1);  % [V]
Ids = [20 * ones(length(x1), 1);
       40 * ones(length(x2), 1)]; % [A]

Fig2b = table(Vgs, Ids, Tj, Rds_on);

% Borrar todas aquellas filas con un NaN

Fig2b = rmmissing(Fig2b);

% Ordenar por Tj y quitar las Tj repetidas promediando los valores de Rds_on que compartan Tj

Fig2b = groupsummary(Fig2b, {'Vgs', 'Ids', 'Tj'}, "mean", "Rds_on"); Fig2b = removevars(Fig2b, "GroupCount"); Fig2b = renamevars(Fig2b, "mean_Rds_on", "Rds_on");

% Remuestrear cada curva en una rejilla común Tj = [25, 175] ºC y forzar que sea creciente y convexa (pendiente no decreciente)

TjGrid = (25:1:175)';
idsLevels = unique(Fig2b.Ids, 'stable');

cleanTables = cell(numel(idsLevels), 1);

n = numel(TjGrid);
D1 = diff(eye(n));      
D2 = diff(eye(n), 2);  
opciones = optimoptions('lsqlin', 'Display', 'off');

for k = 1:numel(idsLevels)
    idx = Fig2b.Ids == idsLevels(k);
    data = sortrows(Fig2b(idx, :), 'Tj');

    [tjUnique, ia] = unique(data.Tj, 'stable');
    rUnique = data.Rds_on(ia);

    A = interp1(TjGrid, eye(n), tjUnique, 'linear', 'extrap');

    r = lsqlin(A, rUnique, -[D1; D2], zeros(size(D1, 1) + size(D2, 1), 1), [], [], [], [], [], opciones);

    cleanTables{k} = table( ...
        15 * ones(numel(TjGrid), 1), ...
        idsLevels(k) * ones(numel(TjGrid), 1), ...
        TjGrid, ...
        r, ...
        'VariableNames', {'Vgs', 'Ids', 'Tj', 'Rds_on'});
end

Fig2b = vertcat(cleanTables{:});

% Forzar que Rds_on crezca con Ids para una misma Tj: R (40 A) >= R (20 A)

idx20 = Fig2b.Ids == 20;
idx40 = Fig2b.Ids == 40;
Fig2b.Rds_on(idx40) = max(Fig2b.Rds_on(idx40), Fig2b.Rds_on(idx20));

Fig2b = sortrows(Fig2b, {'Ids', 'Tj'});

% Representar Datos

figure;
hold on;
grid on;
xlim([25, 175]); ylim([0, 0.12]);
title('Typical on-resistance vs junction temperature')
xlabel('T_j [°C]'); ylabel('R_{DS(on)} [\Omega]');
xticks([25, 75, 125, 175]);

idsLevels = unique(Fig2b.Ids, 'stable');

for k = 1:numel(idsLevels)
    idx = Fig2b.Ids == idsLevels(k);
    data = sortrows(Fig2b(idx, :), 'Tj');

    plot(data.Tj, data.Rds_on, '-', ...
        'DisplayName', sprintf('I_{DS} = %g A', idsLevels(k)));
end

legend('Location', 'best');
hold off;
clearvars -except Fig*;

% Fig 3a - The typical gate-source threshold voltage as a function of junction temperature (IDS = 10 mA, VGS = VDS)

load("DATOS_AN2017-46\SCATTERED DATA The typical gate-source threshold voltage as a function of junction temperature (IDS = 10 mA, VGS = VDS).mat");

x1 = tableData(:, 1);
y1 = tableData(:, 2);

Tj = x1; % [ºC]
Vgs_th = y1; % [V]
Ids = 10e-3 * ones(length(x1), 1); % [A]

Fig3a = table(Ids, Tj, Vgs_th);

% Borrar todas aquellas filas con un NaN

Fig3a = rmmissing(Fig3a);

% Ordenar por Tj y quitar las Tj repetidas promediando los valores de Vgs_th que compartan Tj

Fig3a = groupsummary(Fig3a, {'Ids', 'Tj'}, "mean", "Vgs_th"); Fig3a = removevars(Fig3a, "GroupCount"); Fig3a = renamevars(Fig3a, "mean_Vgs_th", "Vgs_th");

% Eliminar todos los valores que están fuera del rango Tj = [-50, 175] y Vgs_th = [0, 6]

Fig3a = Fig3a(Fig3a.Tj >= -50 & Fig3a.Tj <= 175 & Fig3a.Vgs_th >= 0 & Fig3a.Vgs_th <= 6, :);

% Eliminar valores dispersos

Fig3a.Vgs_th = filloutliers(Fig3a.Vgs_th, 'nearest', 'movmedian', 5);
clearvars -except Fig*;

% Remuestrear en una rejilla Tj = [-50, 175] ºC y forzar que Vgs_th decrezca con Tj

TjGrid = (-50:1:175)';
v = interp1(Fig3a.Tj, Fig3a.Vgs_th, TjGrid, 'pchip', 'extrap');

% Decreciente

v = cummin(v);
Fig3a = table(10e-3 * ones(numel(TjGrid), 1), TjGrid, v, 'VariableNames', {'Ids', 'Tj', 'Vgs_th'});

% Representar Datos

figure;
hold on;
grid on; xlim([-50, 200]); ylim([0, 6]);
title('Typical gate-source threshold voltage as a function of junction temperature (I_{DS} = 10 mA, V_{GS} = V_{DS})')
xlabel('T_j [°C]'); ylabel('V_{GS(th)} [V]');

plot(Fig3a.Tj, Fig3a.Vgs_th, 'k-');

hold off;
clearvars -except Fig*;

% Fig 4a - Typical transfer characteristics (VDS = 20 V)

load("DATOS_AN2017-46\SCATTERED DATA Typical transfer characteristics (VDS = 20 V).mat");

x1 = tableData(:, 1);   x2 = tableData(:, 3);
y1 = tableData(:, 2);   y2 = tableData(:, 4);

clear tableData;

Vgs = [x1; x2];
Ids = [y1; y2];
Vds = 20 * ones(length(Vgs), 1);
Tj = [25 * ones(length(x1), 1);
      175 * ones(length(x2), 1)];

Fig4a = table(Vds, Tj, Vgs, Ids);

% Borrar todas aquellas filas con un NaN

Fig4a = rmmissing(Fig4a);

% Ordenar por Vgs y quitar las Vgs repetidas promediando los valores de Ids que compartan Vgs

Fig4a = groupsummary(Fig4a, {'Vds', 'Tj', 'Vgs'}, "mean", "Ids"); Fig4a = removevars(Fig4a, "GroupCount"); Fig4a = renamevars(Fig4a, "mean_Ids", "Ids");

% Eliminar todos los valores que están fuera del rango Vgs = [0, 20] e Ids = [0, 140]

Fig4a = Fig4a(Fig4a.Vgs >= 0 & Fig4a.Vgs <= 20 & Fig4a.Ids >= 0 & Fig4a.Ids <= 140, :);

% Eliminar valores dispersos

Fig4a = sortrows(Fig4a, {'Tj', 'Vgs'});
[G, ~] = findgroups(Fig4a.Tj);

for k = 1:max(G)
    idx = (G == k);
    Fig4a.Ids(idx) = filloutliers(Fig4a.Ids(idx), 'nearest', 'movmedian', 5);
end

% Forzar que Ids crezca con Vgs en cada curva

Fig4a = sortrows(Fig4a, {'Tj', 'Vgs'});
[G, ~] = findgroups(Fig4a.Tj);

for k = 1:max(G)
    idx = (G == k);
    Fig4a.Ids(idx) = cummax(Fig4a.Ids(idx));
end

% Representar Datos

figure;
hold on;
grid on; xlim([0, 20]); ylim([0, 130]);
title('Typical transfer characteristics (V_{DS} = 20 V)')
xlabel('V_{GS} [V]'); ylabel('I_{DS} [A]');

[G, tjGroup] = findgroups(Fig4a.Tj);

for k = 1:max(G)
    data = sortrows(Fig4a(G == k, :), 'Vgs');

    if tjGroup(k) == 25
        plot(data.Vgs, data.Ids, 'k-', 'DisplayName', 'T_j = 25ºC');
    elseif tjGroup(k) == 175
        plot(data.Vgs, data.Ids, 'r--', 'DisplayName', 'T_j = 175ºC');
    end
end

legend('Location', 'northwest');
hold off;
clearvars -except Fig*;

% Fig 4b -  Typical capacitance as a function of the drain-source voltage 

load("DATOS_AN2017-46\SCATTERED DATA Typical capacitance as a function of the drain-source voltage.mat");

x1 = tableData(:, 1);   x2 = tableData(:, 3);   x3 = tableData(:, 5);
y1 = tableData(:, 2);   y2 = tableData(:, 4);   y3 = tableData(:, 6);

clear tableData;

Vds = [x1; x2; x3]; % [V]
C = [y1; y2; y3]; % [pF]
Tipo = [repmat("Ciss", length(x1), 1);
    repmat("Coss", length(x2), 1);
    repmat("Crss", length(x3), 1)];

Fig4b = table(Tipo, Vds, C);

% Borrar todas aquellas filas con un NaN

Fig4b = rmmissing(Fig4b);

% Ordenar por Vds y quitar las Vds repetidas promediando los valores de C que compartan Vds

Fig4b = groupsummary(Fig4b, {'Tipo', 'Vds'}, "mean", "C"); Fig4b = removevars(Fig4b, "GroupCount"); Fig4b = renamevars(Fig4b, "mean_C", "C");

% Eliminar todos los valores que están fuera del rango Vds = [0.1, 1000] y C = [10, 10000] (ejes logarítmicos de la gráfica)

Fig4b = Fig4b(Fig4b.Vds >= 0.1 & Fig4b.Vds <= 1000 & Fig4b.C >= 10 & Fig4b.C <= 10000, :);

% Eliminar valores dispersos (en escala logarítmica, como la gráfica)

Fig4b = sortrows(Fig4b, {'Tipo', 'Vds'});
[G, ~] = findgroups(Fig4b.Tipo);

for k = 1:max(G)
    idx = (G == k);
    Fig4b.C(idx) = 10.^filloutliers(log10(Fig4b.C(idx)), 'nearest', 'movmedian', 5);
end

% Forzar que las capacidades decrezcan con Vds

Fig4b = sortrows(Fig4b, {'Tipo', 'Vds'});
[G, ~] = findgroups(Fig4b.Tipo);

for k = 1:max(G)
    idx = (G == k);
    Fig4b.C(idx) = cummin(Fig4b.C(idx));
end

% Eliminar todos aquellos valores que no cumplan que Crss < Coss < Ciss para un mismo Vds (comparando con la curva vecina interpolada en escala logarítmica)

pares = ["Crss", "Coss"; "Coss", "Ciss"];
keep = true(height(Fig4b), 1);

for k = 1:size(pares, 1)
    idxMenor = Fig4b.Tipo == pares(k, 1);
    idxMayor = Fig4b.Tipo == pares(k, 2);

    cMayor = 10.^interp1(log10(Fig4b.Vds(idxMayor)), log10(Fig4b.C(idxMayor)), log10(Fig4b.Vds(idxMenor)), 'linear', NaN);
    ok = isnan(cMayor) | Fig4b.C(idxMenor) < cMayor;

    keep(idxMenor) = keep(idxMenor) & ok;
end

Fig4b = Fig4b(keep, :);

% Representar Datos

figure;
grid on; hold on;
set(gca, 'XScale', 'log', 'YScale', 'log');
xlim([0.1, 1000]); ylim([10, 10000]);
title('Typical capacitance as a function of the drain-source voltage')
xlabel('V_{DS} [V]'); ylabel('C [pF]');
xticks([0.1 1 10 100 1000]); xticklabels({'0.1','1','10','100','1000'});
yticks([1 10 100 1000 10000]); yticklabels({'1','10','100','1000', '10000'});

tipos = ["Ciss", "Coss", "Crss"];
estilos = ["k-", "b-", "r-"];

for k = 1:numel(tipos)
    data = sortrows(Fig4b(Fig4b.Tipo == tipos(k), :), 'Vds');
    plot(data.Vds, data.C, estilos(k), 'DisplayName', "C_{" + extractAfter(tipos(k), 1) + "}");
end

legend('Location', 'southwest');
hold off;
clearvars -except Fig*;

% Fig 5 - Reverse current ISD as a function of the voltage at different gate voltages and temperature

load("DATOS_AN2017-46\SCATTERED DATA Reverse current ISD as a function of the voltage at different gate voltages and temperature (Tj  = 25°C).mat");

x1 = tableData(:, 1);   x2 = tableData(:, 3);   x3 = tableData(:, 5);
y1 = tableData(:, 2);   y2 = tableData(:, 4);   y3 = tableData(:, 6);

clear tableData;

Vsd = [x1; x2; x3]; % [V]
Isd = [y1; y2; y3]; % [A]
Vgs = [-5 * ones(length(x1), 1);
    0 * ones(length(x2), 1);
    15 * ones(length(x3), 1)]; % [V]
Tj = 25 * ones(length(Vsd), 1); % [ºC]

Fig5 = table(Tj, Vgs, Vsd, Isd);

load("DATOS_AN2017-46\SCATTERED DATA Reverse current ISD as a function of the voltage at different gate voltages and temperature (Tj = 175°C).mat");

x1 = tableData(:, 1);   x2 = tableData(:, 3);   x3 = tableData(:, 5);
y1 = tableData(:, 2);   y2 = tableData(:, 4);   y3 = tableData(:, 6);

clear tableData;

Vsd = [x1; x2; x3]; % [V]
Isd = [y1; y2; y3]; % [A]
Vgs = [-5 * ones(length(x1), 1);
    0 * ones(length(x2), 1);
    15 * ones(length(x3), 1)]; % [V]
Tj = 175 * ones(length(Vsd), 1); % [ºC]
aux = table(Tj, Vgs, Vsd, Isd);
Fig5 = [Fig5; aux];

% Borrar todas aquellas filas con un NaN

Fig5 = rmmissing(Fig5);

% Ordenar por Vsd y quitar las Vsd repetidas promediando los valores de Isd que compartan Vsd

Fig5 = groupsummary(Fig5, {'Tj', 'Vgs', 'Vsd'}, "mean", "Isd"); Fig5 = removevars(Fig5, "GroupCount"); Fig5 = renamevars(Fig5, "mean_Isd", "Isd");

% Forzar que todas las curvas pasen por el inicio Vsd = 0 V, Isd = 0 A

tvPairs = unique(Fig5(:, {'Tj', 'Vgs'}), 'rows');

zeroRows = tvPairs;
zeroRows.Vsd = zeros(height(tvPairs), 1);
zeroRows.Isd = zeros(height(tvPairs), 1);
zeroRows = movevars(zeroRows, {'Vsd', 'Isd'}, 'After', 'Vgs');
Fig5(Fig5.Vsd == 0, :) = [];
Fig5 = [Fig5; zeroRows];

Fig5 = sortrows(Fig5, {'Tj', 'Vgs', 'Vsd'});

% Eliminar todos los valores que están fuera del rango Vsd = [0, 6] e Isd = [0, 60]

Fig5 = Fig5(Fig5.Vsd >= 0 & Fig5.Vsd <= 6 & Fig5.Isd >= 0 & Fig5.Isd <= 60, :);

% Quitar el ruido de la extracción junto al eje: en las curvas del diodo (Vgs <= 0 V), las corrientes por debajo de 0.5 A (1 % del fondo de escala) se ponen a 0 A

Fig5(Fig5.Vgs <= 0 & Fig5.Isd < 0.5 & Fig5.Vsd > 0, :) = [];

% Eliminar valores dispersos

Fig5 = sortrows(Fig5, {'Tj', 'Vgs', 'Vsd'});
[G, ~, ~] = findgroups(Fig5.Tj, Fig5.Vgs);

for k = 1:max(G)
    idx = (G == k);
    Fig5.Isd(idx) = filloutliers(Fig5.Isd(idx), 'nearest', 'movmedian', 5);
end

% Forzar que Isd crezca con Vsd en cada curva

Fig5 = sortrows(Fig5, {'Tj', 'Vgs', 'Vsd'});
[G, ~, ~] = findgroups(Fig5.Tj, Fig5.Vgs);
keep = true(height(Fig5), 1);

for k = 1:max(G)
    idx = find(G == k);
    I = Fig5.Isd(idx);
    keep(idx) = I > [-Inf; cummax(I(1:end-1))];
end

Fig5 = Fig5(keep, :);

% Eliminar todos aquellos valores que no cumplan que Isd crece con Vgs para un mismo Vsd (comparando con la curva de Vgs inmediatamente superior interpolada en el mismo Vsd)

vgsLevels = unique(Fig5.Vgs);
keep = true(height(Fig5), 1);

for tj = unique(Fig5.Tj)'
    for k = 1:numel(vgsLevels) - 1
        idxMenor = Fig5.Tj == tj & Fig5.Vgs == vgsLevels(k);
        idxMayor = Fig5.Tj == tj & Fig5.Vgs == vgsLevels(k + 1);

        iMayor = interp1(Fig5.Vsd(idxMayor), Fig5.Isd(idxMayor), Fig5.Vsd(idxMenor), 'linear', NaN);
        ok = isnan(iMayor) | Fig5.Isd(idxMenor) <= iMayor;

        keep(idxMenor) = keep(idxMenor) & ok;
    end
end

Fig5 = Fig5(keep, :);

% Representar Datos

figure;
tiledlayout(1, 2);

estilos = containers.Map({-5, 0, 15}, {':', '--', '-'});

for tj = [25, 175]
    nexttile; hold on;
    grid on; xlim([0, 6]); ylim([0, 60]);
    title(sprintf('Reverse current I_{SD}, T_j = %dºC', tj))
    xlabel('V_{SD} [V]'); ylabel('I_{SD} [A]');

    for vgs = [15, 0, -5]
        data = sortrows(Fig5(Fig5.Tj == tj & Fig5.Vgs == vgs, :), 'Vsd');
        if tj == 25, color = 'k'; else, color = 'r'; end
        plot(data.Vsd, data.Isd, [color estilos(vgs)], 'DisplayName', sprintf('V_{GS} = %d V', vgs));
    end

    legend('Location', 'northwest');
    hold off;
end
clearvars -except Fig*;

% N-Channel MOSFET Block Parameters

Main_Vgs = [-5, 0, 7, 10, 13, 15, 17];
Main_Vds = [0:0.1:10, 20, 1000];
Main_T = [25, 175];
Main_Ids = zeros(numel(Main_Vgs), numel(Main_Vds), numel(Main_T));

for t = 1:numel(Main_T)
    tr = Fig4a(Fig4a.Tj == Main_T(t), :);
    for g = 3:numel(Main_Vgs)
        c   = Fig2a(Fig2a.Tj == Main_T(t) & Fig2a.Vgs == Main_Vgs(g), :);
        I20 = max(interp1(tr.Vgs, tr.Ids, Main_Vgs(g), 'linear', 'extrap'), c.Ids(end));
        Ids = interp1([c.Vds; 20], [c.Ids; I20], Main_Vds(1:end-1), 'pchip');
        Main_Ids(g, :, t) = cummax([Ids, I20]);
    end
end

BodyDiode_Vf = 0:0.1:6;
BodyDiode_Tj = [25, 175];
Vgs_apagado = 0;

BodyDiode_If = zeros(numel(BodyDiode_Tj), numel(BodyDiode_Vf));

for k = 1:numel(BodyDiode_Tj)
    c = Fig5(Fig5.Tj == BodyDiode_Tj(k) & Fig5.Vgs == Vgs_apagado, :);
    dentro = BodyDiode_Vf <= c.Vsd(end);
    If = interp1(c.Vsd, c.Isd, BodyDiode_Vf(dentro), 'pchip');
    p  = polyfit(c.Vsd(end-4:end), c.Isd(end-4:end), 1);
    If = [If, c.Isd(end) + p(1)*(BodyDiode_Vf(~dentro) - c.Vsd(end))];
    BodyDiode_If(k, :) = cummax(If);
end

Capacitance_Vds = logspace(log10(0.21), log10(1000), 60);
curva     = @(tipo) Fig4b(Fig4b.Tipo == tipo, :);
interpLog = @(d) 10.^interp1(log10(d.Vds), log10(d.C), log10(Capacitance_Vds), 'pchip', 'extrap');

Capacitance_Ciss = cummin(interpLog(curva("Ciss")));
Capacitance_Coss = cummin(interpLog(curva("Coss"))); 
Capacitance_Crss = cummin(interpLog(curva("Crss")));  

Capacitance_Crss = min(Capacitance_Crss, 0.99*min(Capacitance_Ciss, Capacitance_Coss));

clearvars -except Main_* BodyDiode_* Capacitance_*;
save('N-Channel MOSFET Block Parameters.mat');
clear;
