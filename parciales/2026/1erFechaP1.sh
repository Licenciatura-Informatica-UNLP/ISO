if [ $# -eq 0 ]; then
    echo "debe ingresar un parametro"
    exit 58
fi 
cant=0
if [ -z $SERVICE ]; then 
    SERVICE="local_service"
fi 
archivos=(/var/log/$SERVICE/*)
for i in ${!archivos[@]} 
do
    arch=${archivos[$i]}
    if [ -f $arch ] && grep $1 $arch; then
        ((cant++))
    fi
done
echo $cant
exit 0