# 1. Cargar las librerías necesarias.
using Plots # Para la visualización (heatmap)
using Random # Para generar números aleatorios (ruido)
using Statistics # Para usar la función mean (promedio)

# --- (a) Parte de una matriz binaria M y agrégale ruido aleatorio ---

# 2. Definición de la matriz binaria M (base del Ejercicio 5).
# Vamos a usar una matriz de 5x5 para que el filtro 3x3 pueda aplicarse bien.
A = [1, 1, 1, 1, 1,
     1, 0, 0, 0, 1,
     1, 0, 1, 0, 1,
     1, 0, 0, 0, 1,
     1, 1, 1, 1, 1]
M = reshape(A, 5, 5)

# 3. Generación del ruido.
# rand([-1, 0, 1]) crea un valor aleatorio que puede ser -1, 0, o 1.
# size(M) asegura que el ruido tenga las mismas dimensiones que M.
# El operador '.' (broadcasting) asegura que la suma se haga elemento a elemento.
M_ruido = M .+ rand([-1, 0, 1], size(M))

# 4. Asegurar que los valores queden entre 0 y 1.
# clamp(x, min, max) limita los valores de un arreglo entre min y max.
# Los valores originales 0 o 1 pueden cambiar a -1, 0, 1 o 2.
# Este paso asegura que cualquier valor negativo se convierta en 0, y cualquier valor >1 se convierta en 1.
M_ruido = clamp.(M_ruido, 0, 1)

println("Matriz Original (M):")
display(M)
println("\nMatriz con Ruido (M_ruido):")
display(M_ruido)

# --- (b) Aplica un filtro de suavizado (promedio de vecinos) ---

# 5. Inicializar la matriz filtrada.
# Debe tener las mismas dimensiones que la matriz con ruido.
M_filtrado = zeros(size(M))

# 6. Definir las dimensiones de la matriz.
R, C = size(M) # R = filas, C = columnas

# 7. Aplicar el filtro de promedio 3x3.
# Se itera sobre las celdas internas, excluyendo el borde (fila 1, R, columna 1, C)
# porque el filtro 3x3 no se puede centrar en ellas.
for i in 2:R-1 # Iterar sobre las filas (i)
    for j in 2:C-1 # Iterar sobre las columnas (j)
        # 8. Extraer la vecindad 3x3 centrada en (i, j).
        # Esto es una submatriz de M_ruido desde la fila i-1 hasta i+1,
        # y la columna j-1 hasta j+1.
        vecindad = M_ruido[i-1:i+1, j-1:j+1]
        # 9. Calcular el promedio de los 9 valores de la vecindad.
        # mean() calcula el promedio (suma/9).
        # Round() redondea el valor al entero más cercano (0 o 1) para mantenerla binaria.
        M_filtrado[i, j] = round(mean(vecindad))
    end
end

println("\nMatriz Filtrada (M_filtrado):")
display(M_filtrado)

# --- (c) Visualiza los resultados ---

# 10. Función auxiliar para generar un heatmap.
function plot_image(M, title_str)
    return heatmap(M, c=:greys, axis=false, legend=false, aspect_ratio=:equal, title=title_str)
end

# 11. Generar los tres gráficos.
p1 = plot_image(M, "Original (Limpia)")
p2 = plot_image(M_ruido, "Con Ruido")
p3 = plot_image(M_filtrado, "Filtrada (Promedio 3x3)")

# 12. Combinar los gráficos en una sola figura para compararlos.
plot(p1, p2, p3, layout = (1, 3), size=(900, 300))

# 13. Mostrar la figura combinada.
# display(plot(...))