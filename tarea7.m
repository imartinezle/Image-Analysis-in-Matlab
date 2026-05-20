clear 
clf

I = imread("C:\Users\Irati\OneDrive\Escritorio\Procesamiento de imagenes\Tema 7\redblood.jpg");
subplot(1,3,1)
imshow(I)
title('Original')


%% Preparación

% Mascara de color thresholder
channel1Min = 204.000;
channel1Max = 255.000;
channel2Min = 0.000;
channel2Max = 201.000;
channel3Min = 0.000;
channel3Max = 249.000;
sliderBW = (I(:,:,1) >= channel1Min ) & (I(:,:,1) <= channel1Max) & ...
    (I(:,:,2) >= channel2Min ) & (I(:,:,2) <= channel2Max) & ...
    (I(:,:,3) >= channel3Min ) & (I(:,:,3) <= channel3Max);
BW = sliderBW;

I2 = imfill(BW, "holes")
I3 = bwareaopen(I2, 200);
se = strel('disk', 5)
I4 = imclose(I3, se)
I5 = imclearborder(I4)

L = bwlabel(I5); 

stats = regionprops(L, 'Area', 'Centroid', 'Solidity');  
area = cat(1, stats.Area); 
centroide = cat(1, stats.Centroid)
solidez = cat(1, stats.Solidity)

%% 1. 
%Las que tengan un área mayor de lo normal (dos regiones a punto de separar) marcarlas con un símbolo 'o' azul.
%Las demás con 'x' roja

area_ref = mean(area);    % Área "normal" de un hematíe: usamos la mediana como referencia
area_grande = 1.5 * area_ref;  % 50% más grande que la media

subplot(1,3,2);
imshow(I); 
hold on

for k = 1:length(stats)  % bucle para cada célula
    if area(k) > area_grande
        plot(centroide(k,1), centroide(k,2), 'ob')
    else
        plot(centroide(k,1), centroide(k,2), 'xr')
    end
end
hold off
title('Clasificación por área')

%% 2. Identificar las células que son rugosas (no circulares) con 'x'.

subplot(1,3,3);
imshow(I); 
hold on

for k = 1:length(stats)
    if solidez(k) < 0.9  % célula rugosa/ovalada
        plot(centroide(k,1), centroide(k,2), 'kx')
    end
end
hold off
title('Células rugosas')

linkaxes