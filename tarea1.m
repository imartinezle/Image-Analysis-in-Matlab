%%% TAREA 1
MRI1 = imread("C:\Users\Irati\OneDrive\Escritorio\Procesamiento de imagenes\Tema1\ejercicioMRI\MRI1.jpg");
subplot(2,3,1)
imshow(MRI1)
title('Imagen MRI')

%%
c1 = imread("C:\Users\Irati\OneDrive\Escritorio\Procesamiento de imagenes\Tema1\ejercicioMRI\c1.jpg");
subplot(2,3,2)
imshow(c1)
title('Cerebro')

%%
MRI1sil = imread("C:\Users\Irati\OneDrive\Escritorio\Procesamiento de imagenes\Tema1\ejercicioMRI\MRI1sil.jpg");
subplot(2,3,3)
imshow(MRI1sil)
title('Silueta')

%%
tama= size(c1);
color = [255 0 126]; 
masc = cat(3, ones(tama)*color(1)/255, ones(tama)*color(2)/255, ones(tama)*color(3)/255);

subplot(2,3,4)
imshow(MRI1)
hold on
hm = imshow(masc);
set(hm, 'AlphaData', c1*0.6); 
title('Cerebro coloreado')

%%
tama= size(MRI1sil);
color = [0 255 0]; 
masc = cat(3, ones(tama)*color(1)/255, ones(tama)*color(2)/255, ones(tama)*color(3)/255);

subplot(2,3,5)
imshow(MRI1)
hold on
hm = imshow(masc);
set(hm, 'AlphaData', MRI1sil*0.6); 
title('Silueta coloreada')

%%
tama= size(c1);
color = [255 0 126]; 
masc = cat(3, ones(tama)*color(1)/255, ones(tama)*color(2)/255, ones(tama)*color(3)/255);

tama2= size(MRI1sil);
color2 = [0 255 0]; 
masc2 = cat(3, ones(tama2)*color2(1)/255, ones(tama2)*color2(2)/255, ones(tama2)*color2(3)/255);

subplot(2,3,6)

hm = imshow(masc);
set(hm, 'AlphaData', c1*0.6); 
hold on
hm2 = imshow(masc2);
set(hm2, 'AlphaData', MRI1sil*0.6); 

title('Cerebro y silueta')

linkaxes

