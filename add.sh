#!/bin/bash

# Vérifier qu'on a exactement 2 paramètres
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 nombre1 nombre2"
    exit 1
fi

# Vérifier que ce sont bien des nombres
if ! [[ "$1" =~ ^-?[0-9]+$ ]] || ! [[ "$2" =~ ^-?[0-9]+$ ]]; then
    echo "Erreur : les deux paramètres doivent être des nombres entiers"
    exit 1
fi

# Addition
result=$(( $1 + $2 ))

# Affichage
echo "Résultat : $result"

