# 1. Cargar la librería necesaria para la visualización.
using Plots

# (a) Crea un arreglo unidimensional con valores binarios (0 y 1).
# 2. Definición del arreglo A (9 elementos).
A = [1, 0, 1, 1, 0, 0, 1, 0, 1] 
# Nota: Uso valores Int (enteros) en lugar de Float (1.0) por simplicidad,
# lo cual es perfectamente válido para imágenes binarias.

# 3. Mostrar el arreglo original.
println("Arreglo unidimensional (A): ", A)

# (b) Transforma el arreglo A en una matriz bidimensional utilizando la función reshape.
# 4. Transformación del arreglo A en una matriz M de 3x3.
# Se deben tener 9 elementos para formar una matriz 3x3 (3 * 3 = 9).
M = reshape(A, 3, 3)

# 5. Mostrar la matriz resultante.
println("Matriz bidimensional (M):")
display(M)

# (c) Utiliza una librería para mostrar la matriz como una imagen binaria.
# 6. Generación del gráfico de calor (heatmap).
# heatmap es ideal para visualizar matrices como imágenes.
# c=:greys: Usa una paleta de colores de escala de grises.
# axis=false: Oculta los ejes numéricos para que se vea más como una imagen.
# legend=false: Oculta la leyenda de color.
# El resultado es que 1 se mapea a blanco y 0 a negro.
#p = heatmap(M, c=:greys, axis=false, legend=false, aspect_ratio=:equal, title="Imagen Binaria (3x3)")

# 7. Mostrar la visualización (opcional, si se está en un entorno interactivo).
#display(p)

# --- (d) Prueba con diferentes dimensiones y patrones ---

# 8. Ejemplo de un patrón diferente (e.g., una línea diagonal)
A_diag = [1, 0, 0, 0, 1, 0, 0, 0, 1]
M_diag = reshape(A_diag, 3, 3)

# 9. Generar y mostrar el gráfico de la diagonal.
#p_diag = heatmap(M_diag, c=:greys, axis=false, legend=false, aspect_ratio=:equal, title="Patrón Diagonal (3x3)")
#display(p_diag)

# 10. Ejemplo con una dimensión diferente (e.g., 2x4 = 8 elementos)
A_rect = [1, 1, 1, 1, 0, 0, 0, 0]
M_rect = reshape(A_rect, 2, 4) # 2 filas, 4 columnas

# 11. Generar y mostrar el gráfico rectangular.
p_rect = heatmap(M_rect, c=:greys, axis=false, legend=false, aspect_ratio=:equal, title="Patrón Rectangular (2x4)")
display(p_rect)
