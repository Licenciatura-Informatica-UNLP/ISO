esta_iniciado()
{
    if [ $iniciado -eq 1 ]; then 
        return 0 
    fi 
    return 1
}
init ()
{
    cola=()
    iniciado=1
}
encolar()
{
    if esta_iniciado && [ $# -gt 0 ]; then  
        cola+=($@)
    fi 
}
desencolar()
{
    if esta_iniciado && [ ${#cola[@]} -gt 0 ]; then 
        echo ${cola[0]}
        unset cola[0]
        cola=("${cola[@]}")
    fi 
}
tamanio()
{
    if esta_iniciado; then 
        echo ${#cola[@]}
    fi 
}
imprimir()
{
    if esta_iniciado; then 
        echo ${cola[@]}
    fi
}
if [ $# -lt 3 ]; then 
    echo "debe ingresar minimo 3 parametros ej: script 1 2 3"
    exit 1
fi 
iniciado=0
init
encolar "$@"
imprimir
exit 0