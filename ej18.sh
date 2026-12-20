if [ $# -ne 1 ]; then
    echo debe pasar un usuario como parametro
    exit 1
fi

while true
do
    usuarios=$(who | cut -f1 -d" ") 
    for user in $usuarios
    do
        if [ $user = $1 ]; then
            echo "usuario ${1} logueado en el sistema"
            exit 0
        fi
    done
    sleep 2s
done