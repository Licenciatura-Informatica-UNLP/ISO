archivos=($(ls))
if [ ! -d $HOME/bin ]; then 
    mkdir $HOME/bin
fi 
cant=0
for archivo in "${archivos[@]}"
do 
    if [ -f "$archivo" ] && [ -x "$archivo" ]; then 
        mv "$archivo" $HOME/bin
        echo "se movio el archivo: $archivo"
        ((cant++))
    fi 
done 
echo "se movieron: $cant archivos"
