#################################EJEMPLO 1#############################
lista = [3, 6, 9, 12];
#doble = [x*2 for x in lista];
doble = lista.*2;

println(lista)
println(doble)

#################################EJEMPLO 2#############################
lista2 = [1,2,3,4,5,6];
pares_cdr =[x^2 for x in lista2 if x%2 ==0];

println(lista2)
println(pares_cdr)

#################################EJEMPLO 2#############################
temperatura = [-5,0,10,25,30];

function Fahrenheit(c)
    return (c * 9/5) + 32
end

convertir = Fahrenheit.(temperatura);

println(convertir)