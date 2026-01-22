#!/bin/bash

# Vérifier le nombre d'arguments
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 nouveau_fichier fichier_source"
    exit 1
fi

new_file="$1"
source_file="$2"

# Vérifier que le fichier source existe
if [ ! -f "$source_file" ]; then
    echo "Erreur : le fichier source n'existe pas"
    exit 1
fi

# Copier le contenu
cat "$source_file" > "$new_file"

echo "Contenu copié dans $new_file"
