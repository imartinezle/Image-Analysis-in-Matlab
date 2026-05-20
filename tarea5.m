clear; clf;
RGB = imread("C:\Users\Irati\OneDrive\Escritorio\Procesamiento de imagenes\Tema 6\Calzadas-y-ciudades-700x486.jpg");

%% 1. ORIGINAL
subplot(1,3,1);
imshow(RGB); 
title('1. Original');

%% 2. SOLO CALZADAS
II = irati_mascaracalzadaromana(RGB);  
se = strel('disk', 2);
I3 = imclose(II, se);
I_esqueleto = bwskel(I3, 'MinBranchLength', 15);
subplot(1,3,2);
imshow(I_esqueleto); 
title('2. Calzadas');

%% 3. SUPERPUESTAS
subplot(1,3,3);
imshow(labeloverlay(RGB, I3, 'Colormap', [0 0 1]));  
title('3. Calzadas superpuestas');

linkaxes