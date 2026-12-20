if [ $# -ne 3 ]; then
    echo "Error: Debes ejecutar el script enviando 2 números y un operador: + - * %"
    exit 1
fi
if [ "$3" = "+" ]; then
    echo "suma $(($1 + $2))"
elif [ "$3" = "*" ]; then
    echo "multiplicacion $(($1 * $2))"
elif [ "$3" = "-" ]; then
    echo "resta $(($1 - $2))"
elif [ "$3" = "%" ]; then
    echo "modulo $(($1 % $2))"
fi