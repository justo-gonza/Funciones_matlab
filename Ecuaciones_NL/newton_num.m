function [root, iter] = newton_num(f, x0, tol, max_iter)
%========================================================================================================
  %                           Parámetros de entrada
  %   f          función f(x)
  %   x0         valor inicial (intentar lo mas cercano a la raiz)
  %   tol        tolerancia (ej: 1e-6)
  %   max_iter   máximo número de iteraciones
%========================================================================================================
                                    %Ejemplo de entrada
%f=@(t) t*exp(-t) + (t^2) - 1;
% x=0
% tol=10^-4
% iter=100
% 
% A=newton_num(f,x,tol,iter)
%========================================================================================================
  %                                 Parámetros de Salida
  %   root      raíz aproximada
  %   iter      número de iteraciones realizadas
%========================================================================================================
  h = 1e-6;                                   % Paso para derivada numérica (no tener q calcularla a mano)

for iter = 1:max_iter
    % Evaluación de la función en x0
    x1 = f(x0);
    % Derivada numérica centrada
    dfx = (f(x0 + h) - f(x0 - h)) / (2*h);
    if abs(dfx) < 1e-14
        error('Derivada numérica muy pequeña. El método falla en x0 = %f.', x0);
    end
    % Fórmula de Newton–Raphson
    x_new = x0 - x1 / dfx;
    % Criterio de convergencia
    if abs(x_new - x0) < tol
        root = x_new;
        return;
    end
    x0 = x_new;                                   %Actualización del valor de x
end

% Si sale del bucle sin converger
root = x0;
warning('Se alcanzó el máximo número de iteraciones sin convergencia.');

end

