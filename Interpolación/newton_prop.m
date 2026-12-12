function [PnB]= newton_prop(x, y)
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
% ##A=newton_prop(x, y);
%========================================================================================================
                                    %Parametros de salida

  %   PnB  Coeficientes del polinomio ajustado
  %   PnB= [a0,a1,a2,a3,a4]
  %   a4 x^4 + a3 x^3 + a2 x^2 + a1 x^1 + a0 x^0
%========================================================================================================

%               Función para hacer ajuste de minimos cuadrados para puntos x,y

%========================================================================================================

  x = x(:);                           % Aseguro vectores columna
  y = y(:);
  n = length(x);                      %Cantidad de puntos
  xx = linspace(min(x), max(x), 200); %Puntos para la gráfica

%========================================================================================================
%                                    Matriz de diferencias divididas
%========================================================================================================
  B = zeros(n, n);
  B(:,1) = y;
  for j = 2:n
    for i = 1:(n-j+1)
      B(i,j) = (B(i+1,j-1) - B(i,j-1)) / (x(i+j-1) - x(i));
    end
  end

  PnB = B(1, :);                      %Coeficientes del polinomio

%========================================================================================================
%                               Evaluación del polinomio de Newton

  y_newton = zeros(size(xx));

  for i = 1:n
    term = PnB(i);
    for h = 1:(i-1)
      term = term .* (xx - x(h));
    end
    y_newton = y_newton + term;
  end

%========================================================================================================

%                                     Gráfica de la interpolación

%========================================================================================================
  figure;
  plot(x, y, 'o', 'MarkerSize', 7, 'LineWidth', 1.5);
  hold on;
  plot(xx, y_newton, 'LineWidth', 2);
  title('Interpolación por el método de Newton');
  legend('Datos', 'Polinomio de Newton');
  grid on;

end

