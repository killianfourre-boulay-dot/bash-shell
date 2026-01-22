
if [ "$#" -ne 1 ]; then
	echo "Usage: $0 Hello|Bye"
	exit 1
fi

case "$1" in
	Hello)
	    echo "Bonjour, je suis un script !"
	    ;;
	Bye)
	    echo "Au revoir et bonne journée !"
	    ;;
	*)
	    echo "Argument invalide. Utiliser Hello ou Bye."
	    exit 1
	    ;;
esac
