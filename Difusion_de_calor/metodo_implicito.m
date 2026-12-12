function T = metodo_implicito(x, nt, nx, h, f)
%                         Parámetros
    %   x       Vector espacial
    %   nt      Cantidad de pasos temporales
    %   nx      Cantidad de nodos espaciales
    %   h       Coeficiente
    %   f       Función condición inicial

%========================================================================================================
%========================================================================================================

                              %Desarrollo del método implícito

%========================================================================================================
T=zeros(nt,nx);                              %Definición de mi matriz T
for l=1:nx                                   %Aplicación de f(x)
   T(1,l)=f(x(l));
end
%========================================================================================================
                             %Definición y armado de la matriz A
A=zeros(nx,nx);
A(1,1)=1 + h;
A(1,2)=-h;
A(nx,nx)=1+h;
A(nx,nx-1)=-h;
for y = 2:nx-1
  A(y,y-1)=-h;
  A(y,y)=1+2*h;
  A(y,y+1)=-h;
end

%========================================================================================================

V= zeros(nx,1);                   %Vector auxiliar que almacenara el instante anterior
for t = 2:nt
    V = T(t-1,:)';                %Vector del tiempo anterior
    T(t,:) = (A\V)';              %Resolución del sistema lineal
end

