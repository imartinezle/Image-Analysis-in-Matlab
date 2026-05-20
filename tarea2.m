% TAREA 2
A = imread("C:\Users\Irati\OneDrive\Escritorio\Procesamiento de imagenes\Tema 3\patatas.jpg");
subplot(1,3,1)
imshow(A)
title('Original')

%% ENCONTRAR LA PATATA MÁS GRANDE

level = 0.5                           % modifico el umbral
A2 = imbinarize(A, level); 
[BW, num] = bwlabel(A2);              % BW: matriz de etiquetas, num: nº de objetos

maxCuenta = 0;                        % guardo el mayor número de píxeles
idxMax   = 0;                         % guardo la etiqueta correspondiente

for k = 1:num
    cuenta = sum(BW(:) == k);   % cuenta cuantos píxeles tienen etiqueta k
    if cuenta > maxCuenta
        maxCuenta = cuenta;     % actualiza el máximo
        idxMax= k;              % guarda la etiqueta de la patata más grande
    end
end

% Máscara solo con la patata más grande
patata = (BW == idxMax);        % pongo unos donde está la patata más grande

subplot(1,3,2)
imshow(patata)
title('Patata más grande')

%% PATATA MÁS GRANDE COLOREADA SOBRE EL RESTO
tama= size(patata);
color = [255 0 126]; 
masc = cat(3, ones(tama)*color(1)/255, ones(tama)*color(2)/255, ones(tama)*color(3)/255);

subplot(1,3,3)
imshow(A)
hold on
hm = imshow(masc);
set(hm, 'AlphaData', patata*0.6); 
title('Patata más grande coloreada')

linkaxes