#Algunas funciones comunes para explorar y manipular matrices:

using LinearAlgebra, Statistics
using Random

A= [1 2 3;4 5 6;7 8 9]
size(A)
eltype(A)
ndims(A)
sum(A)
mean(A)
A'
det(A)
inv(A)
rank(A)
trace(A)
A.*2

#MATRICES DE CEROS
 B = zeros(Int,3,3)
 
#MATRICES DE UNOS
C = ones(Float64,2,4)

#MATRICES DE 5X5 DE VALOR 7
D = fill(7,5,5)

#Matriz Aleatoria
R = rand(3,3)

#Matriz Aleatoria de Enteros 0-255
I = rand(0:255,3,3)

#Matriz Secuencial 1...12, luego reestructurada
S = reshape(1:12,3,4)

# EL slicing permite selecionat porciones o vistas de una Matriz
 M = reshape(1:16,4,4)

 #primera fila
 fila1 = M[1,:]

 #Ultima columna
 col4 = M[:,4]

 #Submatriz central
 sub = M[2:3, 2:3]
 
 # Vista sin copiar datos
 v = view(M,1:2,1:2)
 
