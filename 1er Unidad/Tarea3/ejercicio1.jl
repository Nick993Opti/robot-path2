#############################################Ejercicio 1############################################

function gserie(x::Real, n::Int)::Float64
    suma = 0.0
    for k in 0:n
        suma += x^k
    end
    return suma
end
println(gserie(5,10))