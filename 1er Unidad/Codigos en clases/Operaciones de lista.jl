numeros = 1:10;
num = [1, 4, 9, 16, 25];

doble = numeros.*2;
cubos_pares = [x^3 for x in numeros if x%2 == 0];
raices = sqrt.(cubos_pares);

println(cubos_pares)
println(raices)