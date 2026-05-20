clear
clf
readerobj = VideoReader('flexible2_espontaneo.mp4');
propsFilm = get(readerobj);
nframtot = propsFilm.NumFrames;
frames_per_second = propsFilm.FrameRate;
frame_ini = 1;

I1 = read(readerobj, 1);

figure
subplot(3,3,1)
imshow(I1)
title('Frame 1')

%% Dimensiones de la imagen
[H,W,~] = size(I1);

xmin = 1;
xmax = W;
x = (xmin:xmax)';

valory = round(H/2);

AA = zeros(length(x),2);
AA(:,1) = x;
AA(:,2) = valory;

hold on
plot(AA(:,1),AA(:,2),'r','LineWidth',2)
pause

%% Construcción del espaciotemporal

espaciotemp = zeros(nframtot-frame_ini+1,length(x),3,'uint8');

for frame = frame_ini:nframtot
    
    I1 = read(readerobj,frame);
    
    espaciotemp(frame-frame_ini+1,:,:) = I1(valory,x,:);
    
end

subplot(3,3,2)
imshow(espaciotemp)
title('Espacio Temporal')

imwrite(espaciotemp,'Espaciotemporal.png')

%% ==========================
%% MASCARA NARANJA
%% ==========================

I_lab = rgb2lab(espaciotemp);

BW_naranja = (I_lab(:,:,1) >= 0 & I_lab(:,:,1) <= 35.776) & ...
             (I_lab(:,:,2) >= 7.143 & I_lab(:,:,2) <= 23.686) & ...
             (I_lab(:,:,3) >= -15.536 & I_lab(:,:,3) <= 29.854);

BW2 = imopen(BW_naranja,strel('disk',2));
BW2 = imclose(BW2,strel('disk',9));

subplot(3,3,3)
imshow(BW2)
title('Mascara naranja limpia')

%% Centroides naranja

[L,num] = bwlabel(BW2,8);

stats = regionprops(L,'Centroid','Area');

C = cat(1,stats.Centroid);

subplot(3,3,4)
imshow(espaciotemp)
hold on
plot(C(:,1),C(:,2),'g+','MarkerSize',10,'LineWidth',3)
title('Centroides Naranja')

%% Calculo vueltas naranja

y = sort(C(:,2));

N_medias = num;
N_vueltas = num/2;

tol = 5;
y_eventos = y([true; diff(y) > tol]);

y_vueltas = y_eventos(2:2:end);

periodos_frames = diff(y_vueltas);

periodo_medio_frames = mean(periodos_frames);
periodo_medio_seg = periodo_medio_frames/frames_per_second;

vueltas_por_seg = 1/periodo_medio_seg;

rpm = vueltas_por_seg*60;

disp('----- NARANJA -----')
disp(['Medias vueltas = ',num2str(N_medias)])
disp(['Vueltas = ',num2str(N_vueltas)])
disp(['Vueltas/seg = ',num2str(vueltas_por_seg)])
disp(['RPM = ',num2str(rpm)])

%% ==========================
%% MASCARA AZUL
%% ==========================

BW_azul = (I_lab(:,:,1) >= 4.727 & I_lab(:,:,1) <= 56.537) & ...
          (I_lab(:,:,2) >= -15.703 & I_lab(:,:,2) <= -1.422) & ...
          (I_lab(:,:,3) >= -15.536 & I_lab(:,:,3) <= -4.978);

BW2_azul = imopen(BW_azul,strel('disk',2));
BW2_azul = imclose(BW2_azul,strel('line',25,0));
BW2_azul = imclose(BW2_azul,strel('disk',5));
BW2_azul = bwareaopen(BW2_azul,60);

subplot(3,3,5)
imshow(BW2_azul)
title('Mascara azul limpia')

%% Centroides azul

[L_azul,num_azul] = bwlabel(BW2_azul,8);

stats_azul = regionprops(L_azul,'Centroid','Area');

C_azul = cat(1,stats_azul.Centroid);

subplot(3,3,6)
imshow(espaciotemp)
hold on
plot(C_azul(:,1),C_azul(:,2),'g+','MarkerSize',10,'LineWidth',3)
title('Centroides azul')

%% Calculo vueltas azul

y_azul = sort(C_azul(:,2));

N_medias_azul = num_azul;
N_vueltas_azul = num_azul/2;

tol_azul = 5;
y_eventos_azul = y_azul([true; diff(y_azul) > tol_azul]);

y_vueltas_azul = y_eventos_azul(2:2:end);

periodos_frames_azul = diff(y_vueltas_azul);

periodo_medio_frames_azul = mean(periodos_frames_azul);
periodo_medio_seg_azul = periodo_medio_frames_azul/frames_per_second;

vueltas_por_seg_azul = 1/periodo_medio_seg_azul;

rpm_azul = vueltas_por_seg_azul*60;

disp(' ')
disp('----- AZUL -----')
disp(['Medias vueltas = ',num2str(N_medias_azul)])
disp(['Vueltas = ',num2str(N_vueltas_azul)])
disp(['Vueltas/seg = ',num2str(vueltas_por_seg_azul)])
disp(['RPM = ',num2str(rpm_azul)])

%% ==========================
%% METRICAS MEDIAS
%% ==========================

rpm_media = mean([rpm rpm_azul]);
vueltas_seg_media = mean([vueltas_por_seg vueltas_por_seg_azul]);

disp(' ')
disp('----- MEDIA -----')
disp(['RPM MEDIA = ',num2str(rpm_media)])
disp(['Vueltas/seg MEDIA = ',num2str(vueltas_seg_media)])