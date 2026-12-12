function [v] = vander_prop(x, y)
%========================================================================================================
                                    %Parametros de entrada
  %   x       Puntos en x
  %   y       Puntos en y
  %    (Vectores x e y tienen que tener la misma longitud)

%========================================================================================================
                                    %Ejemplo de entrada
% ##x=[-1, -0.5, 2, 2.25, 4, 5];
% ##y=[9.1, 6, -3.5, -3.3, -0.9, 2.5];
% 
% ##A=vander_prop(x, y);
%========================================================================================================
                                    %Parametros de salida

  %   v     Coeficientes del polinomio ajustado
  %   v = [a0,a1,a2,a3,a4]
  %   a4 x^4 + a3 x^3 + a2 x^2 + a1 x^1 + a0 x^0
%========================================================================================================
%                     Datos que extraigo de los parametros de entrada
n=length(x);                            %Cantidad de puntos
xx=linspace(min(x),max(x),100);         %Vector xx para la gráfica
V=zeros(n,n);                           %Matriz de Vandermonde
y_=y';                                  %Traspuesta de y(para calculo posterior)

for i=1:n                               %Formación de la matriz
  for h=1:n
    V(h,i)=x(h)^(i-1);
  endfor
end

v=V\(y_);                               %Calculo mis coeficientes v (primero aparece el independiente)
v_eval=zeros(size(xx));                 %Evaluo
for i=1:n
  v_eval= v_eval + v(i)*(xx).^(i-1);
end

%========================================================================================================
%                 Gráfica de interpolacion por Vandermonde

figure 1
plot(x, y, "bo")
hold on
plot(xx, v_eval, "r-", "LineWidth", 2)
grid on
xlabel("x"),ylabel("y")
title("Interpolación por Vandermonde")
legend("Datos", "Polinomio interpolante")

