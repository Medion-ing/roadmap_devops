# fonction d'affichage

affichage(){
    echo "Bienvenue, $Nom ! l'heure actuelle : $(date +%H:%M:%S)"
}

read -p "entrer votre nom d'utilisateur :" Nom

if [ -z "$Nom" ]; then
  echo "Nom d'utilisateur non fourni. Utilisation de 'Invité'."
  Nom="Invité"
fi

affichage

calcul_somme() {
    local a=$1
    local b=$2
    local resultat=$((a + b))
    echo "La somme de $a et $b est : $resultat"
}
read -p "Entrez le premier nombre : " num1
read -p "Entrez le deuxième nombre : " num2
calcul_somme "$num1" "$num2"
echo "-------------------------------------------------------------------------"    
echo "fin du script de calcul de somme."
echo "-------------------------------------------------------------------------"
date +%Y-%m-%d\ %H:%M:%S
# fin de prise en main independante
# fin du script
