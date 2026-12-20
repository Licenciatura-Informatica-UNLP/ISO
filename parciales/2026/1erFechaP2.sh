esta_logueado()
{
    usuarios=($(who | cut -f1 -d" "))
    for usuario in ${usuarios[@]}
    do
        if [ $1 = $usuario ]; then 
            echo "esta logueado"
            return 0
        fi 
    done 
    echo "no esta logueado"
    return 1
}
cant_archivos()
{
    if esta_logueado $1 ; then 
        exit 58
    fi
    path=$(grep "^$1" /etc/passwd | cut -d: -f6) # asumo que en la fila 6 esta el path a el home del usuario
    echo $(find $path -type f | wc -l)
}
cant_procesos()
{
    if  ! esta_logueado $1 ; then 
        exit 1
    fi 
    ps -u $1 | grep $2 | wc -l
}
if [ $# -eq 0 ]; then 
    echo "debe pasar al menos un argumento"
    exit 1
fi 

esta_logueado "pepe"
cant_archivos "pepe"
cant_procesos "pepe" "h"
exit 0