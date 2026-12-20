vector1=( 1 80 65 35 2 ) 
vector2=( 5 98 3 41 8 )
for ((i=0; i < ${#vector1[@]}; i++))
do 
    n=$((${vector1[i]} + ${vector2[i]}))
    echo "la suma de los elementos de la posicion $i es $n"
done 