clear;
clf;

% TRACKING DE UNA BOLA ENTRE VARIAS SIMILARES
% Se selecciona manualmente la bola inicial y se sigue
% frame a frame usando distancia mínima entre centroides.

readereobj = VideoReader("siloreducido.avi");
propsFilm = get(readereobj)

total_frames = propsFilm.NumFrames;
fps = propsFilm.FrameRate;

%% Inicialización
frame_inicio = 1;
ruta = [];                 % guardar la trayectoria [x y]
centroide_anterior = [];   % Centroide de referencia

%% Bucle principal
for k = frame_inicio:total_frames

    % Leer frame actual
    frame_actual = read(readereobj, k);
    tiempo = k / fps;
    
    imshow(frame_actual);
    title(['Frame: ' num2str(k)]);
    
    %% SEGMENTACIÓN 
    % 1) Pasar a gris y binarizar
    gris = rgb2gray(frame_actual);
    BW = imbinarize(gris, 0.4);
    
    % 2) Aplicar watershed para separar bolas
    BW_inv = ~BW;
    dist = bwdist(~BW_inv);
    dist = -dist;
    etiquetas = watershed(dist);
    etiquetas(~BW_inv) = 0;
    
    % 3) Eliminar ruido y objetos no deseados
    mascara = imbinarize(etiquetas);
    mascara = imclearborder(mascara);
    mascara = bwareaopen(mascara, 500);
    
    %% OBTENER CENTROIDES
    stats = regionprops(mascara, 'Centroid');
    centroides = cat(1, stats.Centroid);
    
    hold on;
    plot(centroides(:,1), centroides(:,2), 'w+');
    
    %% SELECCIÓN 
    if k == frame_inicio
        disp('Selecciona la bola que quieres seguir');
        centroide_anterior = ginput(1);
        plot(centroide_anterior(1), centroide_anterior(2), 'rx');
        pause;
    end
    
    %% CÁLCULO DE DISTANCIAS
    % Construyo matriz donde la primera fila es el centroide anterior
    matriz_dist = cat(1, centroide_anterior, centroides);
    d = pdist(matriz_dist);
    
    % Busco la bola más cercana (umbral 15 píxeles)
    indice = find(d < 15);
    
    % Si no encuentra ninguna cercana paro
    if isempty(indice)
        disp('Objeto perdido: se detiene el tracking.');
        break
    end
    
    centroide_actual = centroides(indice, :);
    
    % Guardar trayectoria
    ruta = [ruta; centroide_actual];
    
    %% VISUALIZACIÓN
    % Bola actual
    plot(centroide_actual(1), centroide_actual(2), 'yo', 'LineWidth', 2);
    
    % Trayectoria acumulada
    plot(ruta(:,1), ruta(:,2), 'r.', 'LineWidth', 2);
    
    hold off;
    pause(0.1);
    
    % Actualizar referencia
    centroide_anterior = centroide_actual;
end

disp('Tracking finalizado.');