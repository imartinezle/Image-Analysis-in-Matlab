clear
clf

%% Imagen original
I = imread("pelotas.jpg");
subplot(2,2,1)
imshow(I)

%% Fondo negro con pelotas en blanco
I2 = rgb2gray(I)
I3 = edge(I2, 'canny');  % filtro pasa altos
I4 = imclose(I3, strel('disk', 5));
I5 = imfill(I4, 'holes');
I6 = bwareaopen(I5, 600); 
subplot(2,2,2)
imshow(I6)


%% Gráfica excentricidad vs circularidad

L = bwlabel(I6); 
stats = regionprops(L, 'Area', 'Eccentricity', 'Circularity');  
excentricidad = [stats.Eccentricity];   
circularidad  = [stats.Circularity];     

subplot(2,2,3);
plot(excentricidad, 'ob', 'DisplayName','Excentricidad');
hold on
plot(circularidad, 'or', 'DisplayName','Circularidad');
hold off
legend('Location','best')

% Podemos comprobar que la excentricidad clasifica mejor los objetos redondos

%% pelotas redondas en rosa
% Umbral óptico: excentricidad < 0.3

idx_redondos = excentricidad < 0.3;  
mask_redondos = ismember(L, find(idx_redondos));

tama = size(I2); 
color = [255 20 147]; 
masc = cat(3, ones(tama)*color(1)/255, ones(tama)*color(2)/255, ones(tama)*color(3)/255);

subplot(2,2,4)
imshow(I)
hold on
hm = imshow(masc);
set(hm, 'AlphaData', mask_redondos);
hold off;

linkaxes