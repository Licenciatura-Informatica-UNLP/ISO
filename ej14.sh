if [ $# -ne 3 ]; then
    echo "se debe pasar un directorio, operacion, y la CADENA como parametro"
    exit 1
fi

for archivo in $(ls $1)
do 
    if [ -f "${1}/${archivo}" ]; then
        case $2 in
        "-a")
            mv "${1}/${archivo}" "${1}/${archivo}${3}"
            ;;
        "-b")
            mv "${1}/${archivo}" "${1}/${3}${archivo}"
            ;;
        *)
            echo "se selecciono algo mas"
            break
            ;;
        esac
    fi
done