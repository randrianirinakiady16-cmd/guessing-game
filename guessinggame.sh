function check_guess {
    local correct_count=$1
    local user_guess=$2

    if [[ $user_guess -eq $correct_count ]]; then
        echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers !"
        exit 0
    elif [[ $user_guess -lt $correct_count ]]; then
        echo "Trop bas. Essayez encore."
    else
        echo "Trop haut. Essayez encore."
    fi
}

echo "Bienvenue dans le jeu de devinettes !"
echo "Pouvez-vous deviner combien de fichiers se trouvent dans le répertoire actuel ?"

file_count=$(ls -1 | wc -l)

while true; do
    read -p "Entrez votre estimation : " guess

    if [[ ! $guess =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre valide."
        continue
    fi

    check_guess $file_count $guess
done

