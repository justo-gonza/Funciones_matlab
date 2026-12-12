%                                     TP FINAL
%========================================================================================================
%========================================================================================================
%78652/6 Reinoso, Ramiro
%78901/4 Gonzalez, Justo Manuel
%78491/7 Verna, Juan Martín
%79602/9 Sorarrain, Juan Cruz
%78672/1 Larrañaga, Juan Cruz
%========================================================================================================
%                                      PUNTO 1
%========================================================================================================
                                        clc
                                       clear
                                     close all
%========================================================================================================
%                             Definición de constantes
A=importdata("TempMed.mat");                                  %Definición matriz de datos
hx=0.05;                                                      %Paso de la posición
ht=60;                                                        %Paso del tiempo
x=0:hx:1;                                                     %Posición x en m
t=0:ht:3600;                                                  %Tiempo en segs
nx=length(x);                                                 %Cantidad de datos de x
nt=length(t);                                                 %Cantidad de datos de t

%                             Selección del ejercicio
j=input("Inciso que querés hacer:  ");
%                               Ejercicio a)     1
%                               Ejercicio b)     2
%                               Ejercicio c)     3


%========================================================================================================
 if j==1                            %Inciso a)

  for i=1: nt
    plot( x, A(i,:),"color",[1-(i/nt),0,(i/nt)]);             %Gráfico bidimensional de los datos
    grid on, axis([0,1,500,1400]),hold on,                    %Dimension y parametros del gráfico
    xlabel("Posición en m"),ylabel("Temperatura en ºC")       %Nombre de los ejes
    title( ['Tiempo en segs: ' int2str(t(i)) ] )              %Indicador del tiempo
    pause(0.05);                                              %Tiempo de actualización del gráfico
  end
%========================================================================================================
 elsif j==2;                          %Inciso b)

  T_prom=ones(1,nt);                                          %Creación de la matriz de promedios
  for i=1:nt                                                  %Recorro en t
    s=0;                                                      %Reseteo del valor de s
    for k=1 : nx                                              %Recorro en x
      s= s+ A(i,k);                                           %Suma de los valores de la temperatura a tiempo t
    end
    T_prom(i)= (s)/ nx;                                       %Promedio en ese t
  end

  plot(t,T_prom)                                              %Gráfica del promedio respecto del tiempo
  grid on                                                     %Ajustes del gráfico
  xlabel("Tiempo en s"), ylabel("Temperatura promedio en ºC");%Nombre de los ejes
%========================================================================================================

 elsif j==3;                          %Inciso c)
  [xx,tt] = meshgrid(x,t);                                    %Definición de los vectores xx y tt
  surface (xx,tt,A);                                          %Gráfica de la superficie
  xlabel("Posicion en m"), ylabel("tiempo en s")              %Nombre de los ejes x,y
  zlabel("Temperatura en ºC"), grid on                        %Nombre del eje z y configuracion del gráfica
 end
 
 