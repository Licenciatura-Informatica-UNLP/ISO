#echo "ingrese la operacion a realizar: 1.ls, 2.pwd, 3.who"
#read num
#if [ $num -eq 1 ]; then
 #   echo $(ls)
#elif [ $num -eq 2 ]; then
 #   echo $(pwd)
#elif [ $num -eq 3 ]; then
 #   echo $(who)
#fi

#!/bin/bash

echo "Seleccione una opción:"
select opcion in Listar DondeEstoy QuienEsta Salir
do
    case $opcion in
        "Listar")
            ls
            ;;
        "DondeEstoy")
            pwd
            ;;
        "QuienEsta")
            who
            ;;
        "Salir")
            exit 0
            ;;
        *)
            echo "Opción no válida."
            ;;
    esac
done 