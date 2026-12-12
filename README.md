# Métodos Numéricos – Scripts en MATLAB/Octave

Colección de funciones y scripts de cálculo numérico desarrollados para la materia y el TP final. Cubre ecuación del calor (diferencias finitas), búsqueda de raíces, interpolación, ajuste por mínimos cuadrados y visualización de datos.

> Compatible con **GNU Octave** y **MATLAB** (algunos scripts usan sintaxis de Octave como `endfor` o `elsif`).

## Contenido

| Archivo | Tema | Descripción |
|---|---|---|
| `metodo_explicito.m` | Ecuación del calor | Diferencias finitas, esquema explícito |
| `metodo_implicito.m` | Ecuación del calor | Diferencias finitas, esquema implícito |
| `bi.m` | Raíces | Método de bisección |
| `newton_num.m` | Raíces | Newton-Raphson con derivada numérica |
| `vander_prop.m` | Interpolación | Interpolación con matriz de Vandermonde |
| `newton_prop.m` | Interpolación | Interpolación por diferencias divididas de Newton |
| `minimos_cuadrados.m` | Ajuste | Ajuste polinómico por mínimos cuadrados |
| `Punto_1.m` | TP final | Visualización de datos de temperatura |
| `TP7_P4.m` | TP 7 | Perfil de Joukowski y sustentación |
| `Leer.txt`, `Leer_1.txt` | Notas | Comparaciones entre métodos |

---

## 1. Ecuación del calor

Ambos métodos resuelven la ecuación del calor 1D con condiciones de borde de Neumann (derivada nula en los extremos).

```matlab
T = metodo_explicito(x, nt, nx, h, f);
T = metodo_implicito(x, nt, nx, h, f);
```

| Parámetro | Descripción |
|---|---|
| `x` | Vector espacial |
| `nt` | Cantidad de pasos temporales |
| `nx` | Cantidad de nodos espaciales |
| `h` | Coeficiente de difusión adimensional (α·Δt/Δx²) |
| `f` | Función handle con la condición inicial |

**Salida:** matriz `T` de `nt × nx`; cada fila es un instante de tiempo.

**Comparación:**

- **Explícito:** simple de implementar, pero es **condicionalmente estable**: requiere `h ≤ 0.5`. Cuanto menor `h`, mejor la precisión.
- **Implícito:** resuelve un sistema lineal por paso (`A\V`), pero es **incondicionalmente estable**: funciona con cualquier `h`.

---

## 2. Búsqueda de raíces

### Bisección – `bi.m`

```matlab
f = @(t) t*exp(-t) + t^2 - 1;
c = bi(f, 0, 1);
```

- Requiere que `f(a)` y `f(b)` tengan signo opuesto (raíz dentro del intervalo).
- Tolerancia fija de `1e-4`, máximo 500 iteraciones.

### Newton-Raphson – `newton_num.m`

```matlab
f = @(t) t*exp(-t) + t^2 - 1;
[root, iter] = newton_num(f, 0, 1e-4, 100);
```

| Parámetro | Descripción |
|---|---|
| `f` | Función handle |
| `x0` | Valor inicial (lo más cercano posible a la raíz) |
| `tol` | Tolerancia |
| `max_iter` | Máximo de iteraciones |

La derivada se aproxima numéricamente (diferencia centrada, paso `1e-6`), por lo que no hace falta derivar a mano.

**Comparación:** Newton-Raphson converge mucho más rápido, pero necesita `f'(x) ≠ 0` cerca de la raíz y `f''` continua. Bisección es más lenta pero siempre converge si hay cambio de signo.

---

## 3. Interpolación

Ambas funciones grafican los datos y el polinomio interpolante.

```matlab
x = [-1, -0.5, 2, 2.25, 4, 5];
y = [9.1, 6, -3.5, -3.3, -0.9, 2.5];

v   = vander_prop(x, y);   % coeficientes [a0, a1, ..., an]
PnB = newton_prop(x, y);   % coeficientes de Newton (diferencias divididas)
```

- **`vander_prop`**: arma la matriz de Vandermonde y resuelve `V\y`. Devuelve los coeficientes en orden ascendente (primero el término independiente).
- **`newton_prop`**: calcula la tabla de diferencias divididas. Devuelve los coeficientes de la **forma de Newton** (`a0 + a1(x-x1) + a2(x-x1)(x-x2) + ...`), no los de la base canónica.

---

## 4. Mínimos cuadrados – `minimos_cuadrados.m`

```matlab
Pn_fit = minimos_cuadrados(x, y, g);   % g = grado del polinomio
```

Usa `polyfit` y grafica el ajuste. Los coeficientes se devuelven en orden **descendente** (`[an, ..., a1, a0]`).

---

## 5. TP final – `Punto_1.m`

Visualiza la evolución de la temperatura a lo largo de una barra de 1 m durante 1 hora (`Δx = 0.05 m`, `Δt = 60 s`). Requiere el archivo `TempMed.mat` en la misma carpeta.

Al ejecutarlo pide un inciso:

| Inciso | Resultado |
|---|---|
| `1` | Animación del perfil de temperatura en el tiempo |
| `2` | Temperatura promedio en función del tiempo |
| `3` | Superficie T(x, t) en 3D |

---

## 6. TP 7 – Perfil de Joukowski – `TP7_P4.m`

Script interactivo que, dado el radio del cilindro `a`, el parámetro `b` (o la relación `b/a`), el ángulo `β` y el ángulo de ataque `α`:

1. Construye la circunferencia en el plano (x, y).
2. Aplica la transformación de Joukowski para obtener el perfil.
3. Grafica ambos y calcula circulación, sustentación y coeficiente de sustentación para `U = 120 km/h`.

---

## Uso

```matlab
% Clonar el repositorio y, desde Octave/MATLAB:
cd ruta/al/repositorio
addpath(pwd)
```

Cada archivo tiene en su cabecera la descripción de parámetros y un ejemplo de entrada.

## Autores

- Reinoso, Ramiro
- Gonzalez, Justo Manuel
- Verna, Juan Martín
- Sorarrain, Juan Cruz
- Larrañaga, Juan Cruz
