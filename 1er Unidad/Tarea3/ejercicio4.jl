# 1. Definición de la función de normalización min-max
# La función toma un vector de datos 'X' y devuelve el vector normalizado.
function min_max_normalize(X::Vector{<:Real})::Vector{Float64}
    # 2. Calcular el valor mínimo del vector X
    min_X = minimum(X)

    # 3. Calcular el valor máximo del vector X
    max_X = maximum(X)

    # 4. Verificar si el rango (max - min) es cero
    range_X = max_X - min_X
    if range_X == 0
        # 5. Si el rango es cero (todos los valores son iguales), la normalización
        # de un vector de ceros (o unos, si se prefiere) del mismo tamaño.
        # Aquí devolvemos un vector de ceros, ya que la división por cero
        # en la fórmula es indefinida y todos los puntos están en el mismo valor.
        return zeros(length(X))
    end

    # 6. Aplicar la fórmula de normalización elemento a elemento.
    # El operador '.' (broadcasting) aplica la operación a cada elemento de X.
    X_normalized = (X .- min_X) ./ range_X

    # 7. Devolver el vector normalizado
    return X_normalized
end

# --- Ejemplo de Uso ---

# 8. Listas de ejemplo para R y E
# Prueba 1
#R = [10.0, 20.0, 5.0, 15.0, 25.0, 30.0, 0.0, 40.0, 35.0, 50.0, 45.0]
#E = [100, 50, 200, 150, 300, 250, 400, 350, 450, 500]
# Prueba 2
R = [10.0, 20.0, 5.0, 15.0, 25.0, 30.0, 0.0, 40.0, 35.0, 50.0, 45.0,45.0, 50.0, 55.0, 60.0,70.0,80.0,90.0,100.0]
E = [100, 50, 200, 150, 300, 250, 400, 350, 450, 500,550,600,650,700,750,800,850,900,950,1000]

# 9. Normalizar la lista R
R_normalized = min_max_normalize(R)

# 10. Normalizar la lista E
E_normalized = min_max_normalize(E)

# 11. Mostrar los resultados
println("Vector R original: ", R)
println("Vector R normalizado (R'): ", R_normalized)
println("\nVector E original: ", E)
println("Vector E normalizado (E'): ", E_normalized)