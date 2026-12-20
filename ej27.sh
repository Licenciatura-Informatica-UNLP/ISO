if [ $# -ne 1 ]; then 
    echo "debe ingresar un nombre de directorio como parametro"
    exit 4
fi 
if [ -d $1 ]; then 
    archivos=($(ls "$1"))
    for archivo in ${archivos[@]} 
    do
        lectura=0
        escritura=0
        path=$1/$archivo
        if [ -f $path ]; then 
            if [ -w $path ]; then 
                ((escritura++))
            fi 
            if [ -r $path ]; then
                ((lectura++))
            fi 
        fi 
        echo "cantidad de archivos con permiso de lectura: $lectura"
        echo "cantidad de archivos con permiso de escritura: $escritura"
    done
    exit 0
fi 
echo "el directorio ingresado no existe"
