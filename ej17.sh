directorios=$(ls)
for dir in $directorios
do
    echo $dir | tr "a-zA-Z" "A-Za-z" | tr -d "aA"
done