clear
clf
I = imread("C:\Users\Irati\OneDrive\Escritorio\Procesamiento de imagenes\Tema 6\tablero-ajedrez.jpg");

Igris = rgb2gray(I);          
Ibin = Igris > 128;  % blanco=1, negro=0

imshow(Ibin);                 
title('Click NEGRO=rellenar | DERECHO=salir');

while 1                   
    [x,y,button] = ginput(1); % esperar click
    
    if button == 3            % derecho = salir
        break;
    end
    
    y2 = round(y); 
    x2 = round(x);  % píxel más cercano
    
    if Ibin(y2,x2) == 0      % es negro?
        Ibin = imfill(Ibin, [y2 x2]); % rellenar
        imshow(Ibin);        % mostrar
    end
end

