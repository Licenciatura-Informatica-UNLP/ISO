num=(10 3 5 7 9 3 5 4)
x=1
for n in ${num[@]} 
do
    x=$(($x * $n))
done
echo ${x}