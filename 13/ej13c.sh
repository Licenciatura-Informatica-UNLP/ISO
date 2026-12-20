if [ -e "$1" ]; then
    echo "existe"
    if [ -f "$1" ]; then
        echo "es un archivo"
    elif [ -d "$1" ]; then
        echo "es un directorio"
    fi
else
    echo "no existe el archivo buscado"
    mkdir "$1"
fi