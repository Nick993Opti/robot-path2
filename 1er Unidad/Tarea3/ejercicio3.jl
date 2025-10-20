#############################################Ejercicio 3############################################

function siete(a::Int, b::Int)
    # Validar que a <= b
    if a > b
        a, b = b, a
    end

    numeros = Int[]  # Arreglo para guardar los números encontrados

    for n in a:b
        if n % 7 == 0 || occursin('7', string(n))
            push!(numeros, n)  # Agregar el número al arreglo
        end
    end

    println("Números que son múltiplos de 7 o contienen el dígito 7:")
    println(numeros)
    println("Total encontrados: $(length(numeros))")
end

# Ejemplo de uso
siete(1, 100)
