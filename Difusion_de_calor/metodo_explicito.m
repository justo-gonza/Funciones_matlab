function T=metodo_explicito (x, nt, nx, h, f)
%                         Parámetros
    %   x       Vector espacial
    %   nt      Cantidad de pasos temporales
    %   nx      Cantidad de nodos espaciales
    %   h       Coeficiente
    %   f       Función condición inicial

%========================================================================================================
%========================================================================================================

%                              Desarrollo del método explícito

%========================================================================================================
T=zeros(nt,nx);                                                     %Matriz T
for l=1:nx                                                          %Definición de la primera fila a partir de f(x)
  T(1,l)=f(x(l));
end
%========================================================================================================

%                           Aplicación del Método explícito
for t=1:nt-1                                                        %Recorro en t
  for i=2:nx-1                                                      %Recorro en x
    T(t+1,i)= T(t,i) + h*(T(t,i+1) - 2*T(t,i) + T(t,i-1) );         %Cálculo explícito
  end
  T(t+1,1) = T(t+1,2);                                              %Borde izquierdo
  T(t+1,nx) = T(t+1,nx-1);                                          %Borde derecho
end
