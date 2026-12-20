select accion in Nuevo Salir
do
    case $accion in
        "Nuevo")
        echo "Seleccionado: Nuevo"
        ;;
        "Salir")
        exit 0
        ;;
    esac
done

#!/bin/bash
opciones=("Salir")

while read -r archivo; do
        if [ -f "${archivo}" ]; then
                if [ "/home/feli/tp3/eje19" != "${archivo}" ]; then
                        opciones+=("${archivo##*/}")
                fi
        fi
done < <(find /home/feli/tp3 -name "eje*")

select opcion in "${opciones[@]}"; do
        case "${opcion}" in
                "Salir")
                        echo "Finalizando"
                        exit 0
                        ;;
                *)
                        bash "/home/feli/tp3/"${opcion}""
                        ;;
        esac
done