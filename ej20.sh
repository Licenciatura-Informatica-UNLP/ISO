Push () {
    pila+=($1)
}
Length () {
    echo ${#pila[@]}
}
Pop () {
    l=$(Length)
    if [ $l -eq 0 ]; then 
        echo "la pila esta vacia"
        return 0
    fi
    unset pila[${l}-1]
}
Print () {
    echo ${pila[@]}
}
pila=()

while true;
do
    select action in push pop length print salir
    do
        case $action in 
            "push")
            echo "ingrese el elemento a agregar"
            read x
            Push ${x}
            ;;
            "pop")
            Pop
            ;;
            "length")
            Length
            ;;
            "print")
            Print
            ;;
            "salir")
            exit 0
            ;;
        esac
    done
done