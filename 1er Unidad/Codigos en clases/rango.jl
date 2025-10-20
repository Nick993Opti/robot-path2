r1 = 1:10
lista = collect(r1)
#println(lista)

R2= 0:2:1000
l2 = collect(R2)
#println(l2)

#vcat() concatenar en vertical
#hcat() concatenar en horizontal
l3 = vcat(lista,l2)
#l4 = hcat(lista,l2)
println(l3)
#println(l4)
