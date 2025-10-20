function suma(a, b)
    return a+b
end

println(suma(2,3))

function suma_tipos(a::Int, b::Int)::Int
    return a + b
end

println(suma_tipos(3, 5))
#println(suma_tipos(2.5,4))

function es_par(n::Int)::Bool
    return n % 2 == 0
end
println(es_par(4))