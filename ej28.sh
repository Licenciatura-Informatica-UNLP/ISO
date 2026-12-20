esta() {
    indice=-1
    busco=$1
    for i in ${!archivos[@]}; do 
        if [ "$1" = "${archivos[i]}" ]; then 
            indice=$i 
            break
        fi 
    done 
}
verArchivo() {
    esta $1
    if [ $indice -eq -1 ]; then 
        echo "Archivo no encontrado"
        return 5
    fi 
    cat /home/$1
}
cantidadArchivos() {
    echo ${#archivos[@]}
}
borrarArchivo() {
    esta $1
    if [ $indice -eq -1 ]; then
        echo "Archivo no encontrado"
        return 10
    fi 
    echo "quiere eliminar el archivo logicamente? Si No"
    read choice
    if [ "$choice" = "Si" ]; then 
        unset archivos[$indice]
    elif [ "$choice" = "No" ]; then 
        unset archivos[$indice]
        rm /home/$1
    fi
}
archivos=($(ls /home | grep "\.doc$"))

select action in verArchivo cantidadArchivos borrarArchivo salir
do 
    case $action in 
        "verArchivo")
            echo "ingrese el nombre del archivo que quiere ver"
            read name
            verArchivo $name
        ;;
        "cantidadArchivos")
            cantidadArchivos
        ;;
        "borrarArchivo")
            echo "ingrese el nombre del archivo a eliminar"
            read name
            borrarArchivo $name
        ;;
        "salir")
        exit 0
        ;;
        esac
done