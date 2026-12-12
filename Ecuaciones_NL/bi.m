function[c]= bi (f,a,b)
%========================================================================================================
                                    %Parametros de entrada
  %   f       Función que le quiero encontrar raices
  %   a       Punto a la izquierda
  %   b       Punto a la derecha
  %    Entre a y b solo detecta 1 sola raiz, ademas si o si tiene que estar dentro, sino falla

%========================================================================================================
                                    %Ejemplo de entrada
% ##f=@(t) t*exp(-t) + (t^2) - 1;
% ##a=0
% ##b=1;
% 
% ##A=bi(f,a,b)
%========================================================================================================
                                    %Parametros de salida

  %   c       Raiz de la funcion
  %Si el output es "No hay raices en ese intervalo", efectivamente no hay raices...
%========================================================================================================

%                                      Bisección
%                                    Sin condiciones
%
%========================================================================================================
iter=0;
while abs((b-a))> 10^(-4)
  if iter==500
    disp("No hay raices en ese intervalo")
    break
  else
    c=(a+b)/2;
    if f(a) * f(c)<0
      b=c;
    else
    f(c)*f(b)<0;
      a=c;
    end
  iter=iter+1;
  end

end

