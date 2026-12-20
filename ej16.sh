if [ $# -ne 1 ]; then
    echo debe pasar una extension de archivo como parametro
    exit 1
fi
 #esto es para solo el usuario que ejecuta el script
cantidad=$(find . -name "*${1}" | wc -l)
echo "$(whoami) ${cantidad}" >> reporte.txt

 #esto es para todos los usuarios del sistema
 #el primer echo de reporte es para borrar los datos
#echo "" > reporte.txt
#usuarios=$(cat /etc/passwd | cut -d: -f1)
#for usuario in $usuarios
#do
 #   cantidad=$(find /home/${usuario} -name "*${1}" 2>/dev/null | wc -l)
  #  echo "${usuario} ${cantidad}" >> reporte.txt
#done