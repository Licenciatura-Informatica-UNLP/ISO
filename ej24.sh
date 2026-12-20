usuarios=($(grep "^users" /etc/group | cut -d: -f4 | tr ',' ' '))
usuarios+=("hola") #parametro de prueba
if [ "${1}" = "-b" ]; then 
    if [ $# != 2 ]; then
        echo "debe ingresar el nro de posicion del arreglo"
        exit 1
    fi 
    if [ $2 -gt $((${#usuarios[@]}-1)) ]; then 
        echo "valor ingresado mayor al tamanio del arreglo"
        exit 1
    fi
    echo ${usuarios[$2]}
elif [ "${1}" = "-l" ]; then 
    echo ${#usuarios[@]}
    exit 0
elif [ "${1}" = "-i" ]; then 
    echo ${usuarios[@]}
    exit 0
fi
