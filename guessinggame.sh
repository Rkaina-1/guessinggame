#!/usr/bin/env bash
# File: guessinggame.sh

# Compte les fichiers ordinaires (non caches) du repertoire actuel
function count_files {
    local count=0
    for item in *
    do
        if [[ -f $item ]]
        then
            count=$((count + 1))
        fi
    done
    echo "$count"
}

answer=$(count_files)
echo "Combien de fichiers y a-t-il dans le repertoire actuel ?"

while true
do
    read -r -p "Votre reponse : " guess || exit 1
    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez saisir un nombre entier positif."
    elif [[ $((10#$guess)) -lt $answer ]]
    then
        echo "Trop bas, essayez encore."
    elif [[ $((10#$guess)) -gt $answer ]]
    then
        echo "Trop haut, essayez encore."
    else
        echo "Felicitations, vous avez trouve !"
        break
    fi
done
