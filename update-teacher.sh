#!/bin/bash

# synchronisation du dépôt courant avec le dépôt du formateur
# effectue un commit horodaté et comportant l'id du dernier commit formateur
# lance l'installation des dépendances

# dépôt courant
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

# lecture du lien du dépôt GitHub formateur git@github.com/.../.git
repos_teacher=""

while [ "$repos_teacher" == "" ]
do
  read -p "Entrez le lien git SSH du formateur : " repos_teacher
done

echo -e "Lien git SSH formateur : \033[32m$repos_teacher\033[0m"

# clone dans $repos_dir
repos_dir="/tmp/SA06-challenge-orecipes-teacher"
git clone $repos_teacher $repos_dir

if [ $? != 0 ]
then
  echo -e "\033[1;31mProblème de clonage, vérifiez le lien SSH\033[0;0m"
  exit 1
fi

echo -e "\033[34mclone OK\033[0;0m"

# copie des fichiers
cp -fr $repos_dir/package*.json ./
cp -fr $repos_dir/index.html ./
cp -fr $repos_dir/public ./
cp -fr $repos_dir/src ./

echo -e "\033[34mcopie OK\033[0;0m"

# récupération numéro commit formateur
cd $repos_dir
last_commit_id=`git rev-parse --short HEAD`
cd $SCRIPT_DIR

# suppression du dépôt cloné
rm -fr $repos_dir

echo -e "\033[34msuppression dépôt OK\033[0;0m"

# commit
date=$(date '+%Y-%m-%d %H:%M:%S')
git add .
git commit -m "synchro dépôt formateur ($date - $last_commit_id)"

echo -e "\033[34mcommit OK\033[0;0m"

# install npm
npm i

echo
echo "==========================================="
echo -e "|     \033[1;32mOpération terminée avec succès.\033[0;0m     |"
echo "|                                         |"
echo "| Synchro avec dépôt formateur effectuée. |"
echo "| Commit du dépôt local effectué.         |"
echo -e "| \033[1;31mPas de push effectué.\033[0;0m                   |"
echo "| Installation des dépendances effectuée. |"
echo "==========================================="
