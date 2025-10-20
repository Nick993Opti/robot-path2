# Número de cigarros y si es fin de semana
cigarros = 60
es_fin_de_semana = true

# Verificar si la fiesta es exitosa
if es_fin_de_semana
    if cigarros >= 40
        println(true)
    else
        println(false)
    end
else
    if cigarros >= 40 && cigarros <= 60
        println(true)
    else
        println(false)
    end
end

