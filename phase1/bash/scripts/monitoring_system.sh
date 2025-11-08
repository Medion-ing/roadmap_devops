#!/bin/bash

# Rediriger tout vers le log de monitoring
exec >> ~/logs/monitoring_cron.log 2>&1

echo "-------------------------------------------------------------------------"
echo "✅ starting monitoring system by Nabster..."
echo "-------------------------------------------------------------------------"

echo "Date et heure de démarrage : "

date +%Y-%m-%d\ %H:%M:%S

echo "-------------------------------------------------------------------------"
echo "✅ Récupération des métriques (CPU, RAM, Disque)..."
echo "-------------------------------------------------------------------------"

UTIL_CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}' | cut -d. -f1)
UTIL_RAM=$(free -m | awk 'NR==2{printf "%.0f", $3*100/$2 }')
UTIL_DISK=$(df -h | awk '$NF=="/"{printf "%s", $5}' | cut -d% -f1)
echo "Utilisation CPU actuelle : $UTIL_CPU%"
echo "Utilisation RAM actuelle : $UTIL_RAM%"
echo "Utilisation Disque actuelle : $UTIL_DISK%"

echo "-------------------------------------------------------------------------"
echo "✅ Définition des seuils d'alerte..."
echo "-------------------------------------------------------------------------"

SEUIL_CPU=40
SEUIL_RAM=75
SEUIL_DISK=80
echo "Seuil CPU : $SEUIL_CPU%"
echo "Seuil RAM : $SEUIL_RAM%"
echo "Seuil Disque : $SEUIL_DISK%"


# Comparation métriques vs seuils..."

ALERTES=()
if [ "$UTIL_CPU" -gt "$SEUIL_CPU" ]; then
    ALERTES+=("⚠️ Alerte CPU : Utilisation actuelle $UTIL_CPU% dépasse le seuil de $SEUIL_CPU%")
fi
if [ "$UTIL_RAM" -gt "$SEUIL_RAM" ]; then
    ALERTES+=("⚠️ Alerte RAM : Utilisation actuelle $UTIL_RAM% dépasse le seuil de $SEUIL_RAM%")
fi
if [ "$UTIL_DISK" -gt "$SEUIL_DISK" ]; then
    ALERTES+=("⚠️ Alerte Disque : Utilisation actuelle $UTIL_DISK% dépasse le seuil de $SEUIL_DISK%")
fi




echo "--------------------------------------------------------------------------"
echo "✅ Génération des alertes..."
echo "--------------------------------------------------------------------------"
if [ ${#ALERTES[@]} -eq 0 ]; then
    echo "✅ Aucun dépassement de seuil détecté. Système stable."
else
    for alerte in "${ALERTES[@]}"; do
        echo "$alerte"
    done
fi


echo "-------------------------------------------------------------------------"
echo "✅ Envoies des notifications..."
echo "-------------------------------------------------------------------------"

# Créer le dossier de logs si inexistant
mkdir -p ~/logs

if [ ${#ALERTES[@]} -gt 0 ]; then
    # Journalisation des alertes
    for alerte in "${ALERTES[@]}"; do
        echo "$(date) - $alerte" >> ~/logs/monitoring.log
    done
    
    echo "Envoi des notifications par email..."
    
    # Configuration Gmail - TESTÉE ET FONCTIONNELLE !
    EXPEDITEUR="medionnarcisse68@gmail.com"
    DESTINATAIRE="narcissemedion@gmail.com"
    source ~/.monitoring_secrets 
    
    # Construction du message
    SUJET="🚨 Alerte Monitoring - $HOSTNAME"
    MESSAGE="
Alerte de Monitoring Système
Serveur: $HOSTNAME  
Date: $(date)

Alertes détectées:
$(printf '%s\n' "${ALERTES[@]}")

Métriques actuelles:
- CPU: $UTIL_CPU%
- RAM: $UTIL_RAM%
- Disque: $UTIL_DISK%

---
Monitoring System by Nabster
"
    
    # Envoi avec sendemail - CONFIGURATION TESTÉE
    sendemail \
        -f "$EXPEDITEUR" \
        -t "$DESTINATAIRE" \
        -u "$SUJET" \
        -m "$MESSAGE" \
        -s "smtp.gmail.com:587" \
        -o tls=yes \
        -xu "$EXPEDITEUR" \
        -xp "$MOT_DE_PASSE_APP"
    
    # Vérifier le succès
    if [ $? -eq 0 ]; then
        echo "✅ Email envoyé avec succès à $DESTINATAIRE"
    else
        echo "❌ Échec envoi email"
    fi
    
else
    echo "📝 Aucune alerte - journalisation des métriques normales..."
    echo "$(date) - CPU: $UTIL_CPU% RAM: $UTIL_RAM% DISK: $UTIL_DISK% - Système stable" >> ~/logs/monitoring.log
fi

echo "Notifications traitement terminé."