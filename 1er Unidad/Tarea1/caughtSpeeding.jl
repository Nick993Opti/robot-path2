# Velocidad del conductor y si es su cumpleaños
velocidad = 82
es_cumpleaños = true

# Ajuste si es cumpleaños
if es_cumpleaños
    velocidad = velocidad + 5
end

# Determinar el tipo de multa
if velocidad <= 60
    resultado = 0
elseif velocidad <= 80
    resultado = 1
else
    resultado = 2
end

println("Resultado: ", resultado)
