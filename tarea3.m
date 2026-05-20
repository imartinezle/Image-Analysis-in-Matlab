% TAREA 3
%% Imagen original
A = imread("C:\Users\Irati\OneDrive\Escritorio\Procesamiento de imagenes\Tema 4\onion1.jpg");
subplot(1,3,1)
imshow(A)
title('Original')

%% Contar el numero de nucleos de la cebolla
% Aplicar la máscara creada por Color Thresholder
BW = irati_contarcelulas(A);

BW = bwareaopen(BW, 60); % elimina objetos pequeños
BW = imclose(BW, strel('disk', 4))
BW = imfill(BW, 'holes');

subplot(1,3,2)
imshow(BW)
title('Máscara binaria')

%% Contar núcleos
[L,num] = bwlabel(BW);
subplot(1,3,3)
colores = rand(max(max(L)), 3)
imshow(label2rgb(L, colores))
title(['Núcleos detectados: ' num2str(num)])

linkaxes

