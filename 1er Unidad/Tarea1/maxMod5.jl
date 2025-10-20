# Dos números enteros
a = 12
b = 7

# Determinar el valor según las reglas
if a == b
    resultado = 0
elseif a % 5 == b % 5
    # Si tienen el mismo resto al dividir por 5, devolver el menor
    if a < b
        resultado = a
    else
        resultado = b
    end
else
    # Devolver el mayor
    if a > b
        resultado = a
    else
        resultado = b
    end
end

println("Resultado: ", resultado)