# Cantidades de té y dulces
te = 6
dulces = 12

# Evaluar la calidad de la fiesta
if te < 5 || dulces < 5
    resultado = 0
elseif te >= 2 * dulces || dulces >= 2 * te
    resultado = 2
else
    resultado = 1
end

println("Resultado de la fiesta: ", resultado)
