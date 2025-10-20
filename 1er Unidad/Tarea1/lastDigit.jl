# Tres números enteros no negativos
a = 27
b = 57
c = 43

# Obtener el último dígito de cada número
ultimo_a = a % 10
ultimo_b = b % 10
ultimo_c = c % 10

# Verificar si dos o más tienen el mismo último dígito
if ultimo_a == ultimo_b || ultimo_a == ultimo_c || ultimo_b == ultimo_c
    println(true)
else
    println(false)
end