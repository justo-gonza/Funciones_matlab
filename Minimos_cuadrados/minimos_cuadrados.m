function [Pn_fit] = minimos_cuadrados(x, y, g)
%========================================================================================================
                                    %Parametros de entrada
  %   x       Puntos en x
  %   y       Puntos en y
  %   g       Grado del polinomio con que ajusto
  %    (Vectores x e y tienen que tener la misma longitud)

%========================================================================================================
                                    %Ejemplo de entrada
% ##x=[-1, -0.5, 2, 2.25, 4, 5];
% ##y=[9.1, 6, -3.5, -3.3, -0.9, 2.5];
% ##g = 2;
% 
% ##A=minimos_cuadrados(x, y, g);
%========================================================================================================
                                    %Parametros de salida

  %   Pn_fit  Coeficientes del polinomio ajustado
  %   Pn_fit= [a4,a3,a2,a1,a0]
  %   a4 x^4 + a3 x^3 + a2 x^2 + a1 x^1 + a0 x^0
%========================================================================================================

%               Funcion para hacer ajuste de minimos cuadrados para puntos x,y

%========================================================================================================



n=length(x);                        %Cantidad de puntos
xx=linspace(min(x),max(x),100);     %Armo vector xx

Pn_fit=polyfit(x,y,g);              %Polyfit con grado g

y_a=polyval(Pn_fit,xx);             %Evaluación en base al polinomio Pn_fit, iniciando por el independiente

%========================================================================================================
%                 Gráfica del ajuste de minimos cuadrados

figure
 plot(x, y, "bo", "LineWidth", 1.5)
 hold on
 plot(xx, y_a, "r-", "LineWidth", 2)
 grid on
 xlabel("x")
 ylabel("y")
 title(sprintf("Ajuste por minimos cuadrados: grado %d", g))
 legend("Datos", "Ajuste")
 hold off

