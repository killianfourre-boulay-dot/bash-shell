#!/bin/bash

while true; do
read -p "Entrer identifiant emal : " to_recipient
if [[ "$to_recipien" =~ [a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4} ]]
then
	break;
emse
	echo "Veuillez entrer une adresse mail valide"
fi
done

