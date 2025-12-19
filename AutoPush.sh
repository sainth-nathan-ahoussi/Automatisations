#!/usr/bin/bash
#Automatisation of the processus of pushing things in a repository Github

#N'oubliez pas de réaliser la commande chmod +x AutoPush.sh pour donner les permissions au script

# Faire ces 2 lignes de commandes seulement si vous obtenez des problèmes de ligne au lancement du script cela est lié au format de ligne :
# sudo apt install dos2unix
# dos2unix AutoPush.sh 


set -euo pipefail

git rev-parse --is-inside-work-tree > /dev/null 2>&1 || {
	echo "This is not a Git Repository"
	exit 1
}

git status

read -p "Adding all the files ? (y/n) : " confirm
[ "$confirm" != "y" ] && exit 0

git add .

read -p "Commit message : " commitMessage
[ -z "$commitMessage" ] && { echo "Empty Commit Message"; exit 1; } 

git commit -m "$commitMessage"

branch= $(git branch --show-current)
echo "Push to the branch: $branch"
git push -u origin "$branch"
