clc
clear all
close all

%Programa para el punto 4 para cualquier ángulo de ataque alpha, beta y cualquier radio

% Entrada de parámetros iniciales
a = input('Radio del cilindro: ');
j = input('(1) b/a o (2) b directamente?: (Responder 1 o 2) ');
if j == 1
    b_sobre_a = input('Relación b/a: ');
    b = b_sobre_a * a;
elseif j == 2
    b = input('Valor de b: ');
    b_sobre_a = b / a;
else
    disp('Input incorrecto, Ejecute nuevamente e ingrese 1 o 2.');
    return
end
k = input('Beta en grados (deg) o radianes (rad)? ', 's');
if strcmpi(k, 'deg')
    beta_grad = input('Beta en grados: ');
    beta_rad = deg2rad(beta_grad);
elseif strcmpi(k, 'rad')
    beta_rad = input('Beta en radianes: ');
    beta_grad = rad2deg(beta_rad);
else
    disp('Input incorrecto');
    return
end
o = input('Ángulo de ataque en grados (deg) o radianes (rad)? ', 's');
if strcmpi(o, 'deg')
    alpha_grad = input('alpha en grados: ');
    alpha_rad = deg2rad(beta_grad);
elseif strcmpi(o, 'rad')
    beta_rad = input('Beta en radianes: ');
else
    disp('Input incorrecto');
    return
end

%En base a estos parámetros se construye toda la circunferencia:

%Centro de la circunferencia:
xc=-b + a*cos(beta_rad); % Términos Reales
yc= a*sin(beta_rad); % Va sin el -b, porq solo se toman los temirnos imaginarios

%Obtención de todas las demas coordenadas del círculo
t=linspace(0,2*pi,500);
x= xc + a.*cos(t);
y= yc + a.*sin(t);

%Con esto tengo totalmente definido el cilindro
%En base a esto entonces se calculan las coordenadas del perfil
k=x.^2 + y.^2;
x_prim= x.*(1+ (b^2)./k);
y_prim= y.*(1- (b^2)./k);

%Entonces ahora ya se podría Graficar cualquier perfil

figure

subplot(1,2,1)
plot(x,y,'b-','LineWidth', 1.8);hold on
plot(xc, yc, 'bo')
plot(-b,0,'rx');
title('Circunferencias en plano (x,y)')
axis equal;grid on;


subplot(1,2,2)
plot(x_prim,y_prim,'LineWidth', 1.8);
title ('Perfil de Joukowski en plano x_prim,y_prim')
axis equal;grid on

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%Datos:
U=120; %km/h
U=U/3.6; %m/seg

rho=1.2; %Densidad
g=9.8; %gravedad

c=4*a;   %Aproximación de la cuerda del perfil c=4a

%Para la sustentación entonces:
circ=4*pi * U * a * sin(alpha_rad + beta_rad);  %Cálculo del término de circulacion Gamma
Lift=rho * U * circ; %Fy= densidad u gamma
Lift_kg= Lift/g; %Expresion del Lift en kg/m

c_l= Lift/(0.5 *rho*(U^2)); %Despejo directamente el valor del c_l de la expreison








