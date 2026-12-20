if [ $# -eq 0 ]; then
    echo "ingrese por lo menos un parametro"
    exit 1
fi 
rutas=("$@")
cant=0
for((i=0; i < $#; i++))
do 
    if [ -e ${rutas[$i]} ]; then 
        if (($i % 2 == 0)); then 
            if [ -d ${rutas[$i]} ]; then 
                echo "el archivo ${rutas[$i]} es un directorio"
            elif [ -f ${rutas[$i]} ]; then
                echo "el archivo ${rutas[$i]} es un file"
            fi 
        fi 
    else  
        ((cant++))
    fi 
done 

echo "cantidad de archivos inexistentes: $cant"