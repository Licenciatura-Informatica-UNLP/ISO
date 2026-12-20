if [ $# -eq 0 ]; then 
    echo "debe pasar un path como argumento"
    exit 1
fi 
if [ ! -f $1 ]; then
    echo "el archivo $1 no existe"
    exit 2
fi 
cant=0
i=0
lineas=($(cat $1 | tr " " ";"))
actual=($(echo ${lineas[i]} | cut -d";" -f3 ))
for linea in ${lineas[@]}
do
    ip=($(echo ${lineas[i]} | cut -d";" -f3 ))
    echo "ip $ip"
    if [ $actual == $ip ]; then
        #if [ $grep ${lineas[i]}]
        ((cant++))
    else 
        if [ $cant -ge 5 ]; then
            echo "IP: $actual cantidad de fallos: $cant"
        fi 
        actual=$ip
        cant=0  
    fi 
    ((i++))
done 

