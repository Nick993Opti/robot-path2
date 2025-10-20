using Statistics   #using es para agregar librerias

calificaciones = [0.5, 9.0, 7.5, 10.0, 9.0]
sublista =calificaciones[1:end]

suma = sum(calificaciones)
#promedio = sum/length(calificaciones)
promedio2 = mean(calificaciones)

println(promedio2)
println(sublista)