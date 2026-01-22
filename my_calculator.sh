
a=$1
op=$2
b=$3

if [ "$op" = "+" ]; then
    echo "$1 $2 $3" | bc
elif [ "$op" = "-" ]; then
    echo "$1 $2 $3" | bc
elif [ "$op" = "x" ]; then
    echo "$1 $2 $3" | bc
elif [ "$op" = "/" ]; then
    echo "scale=3; $1 $2 $3" | bc
else
    echo "Opération inconnue"
fi
