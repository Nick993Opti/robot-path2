#############################################Ejercicio 2############################################

function traslape(a::Float64, b::Float64, c::Float64, d::Float64)::Bool
    # Asegurar que los intervalos estén ordenados
    if a > b
        a, b = b, a
    end
    if c > d
        c, d = d, c
    end

    # Verificar traslape
    return max(a, c) <= min(b, d)
end

# Ejemplos de uso
println(traslape(1.0, 5.0, 4.0, 8.0))   # true  -> se traslapan
println(traslape(1.0, 3.0, 4.0, 6.0))   # false -> no se traslapan
println(traslape(2.0, 6.0, 6.0, 10.0))  # true  -> tocan en el punto 6