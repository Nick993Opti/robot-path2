# Tres números enteros del billete de lotería
a = 3
b = 7
c = 2

# Calcular las sumas de los pares
suma_ab = a + b
suma_bc = b + c
suma_ac = a + c

# Determinar el resultado según las reglas
if suma_ab == 10 || suma_bc == 10 || suma_ac == 10
    resultado = 10
elseif suma_ab == suma_bc + 10 || suma_ab == suma_ac + 10
    resultado = 5
else
    resultado = 0
end

println("Resultado: ", resultado)
