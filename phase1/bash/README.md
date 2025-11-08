# Script Bash utiles - Nabster

-------------------------------------------------------------------------
# 1- 📊 Système de Monitoring Bash 
-------------------------------------------------------------------------

## 🎯 Description

Un système de monitoring complet développé en Bash qui surveille l'utilisation CPU, RAM et disque, et envoie des alertes email en cas de dépassement de seuils.

## 🚀 Fonctionnalités

### ✅ Métriques Surveillées
- **CPU** : Pourcentage d'utilisation processeur
- **RAM** : Pourcentage de mémoire utilisée  
- **Disque** : Pourcentage d'espace utilisé sur la partition racine

### 🚨 Système d'Alerte
- **Seuils configurables** pour chaque métrique
- **Détection automatique** des dépassements
- **Alertes multiples** gérées simultanément
- **Notifications email** via Gmail SMTP

### 📝 Journalisation
- **Logs détaillés** avec timestamps
- **Historique** des alertes et états stables
- **Fichiers séparés** pour Cron et monitoring général

## 🛠 Technologies Utilisées

- **Bash Scripting**
- **Commandes système** : `top`, `free`, `df`
- **Traitement texte** : `awk`, `grep`, `cut`
- **Emails** : `sendemail` avec SMTP Gmail
- **Planification** : `cron`

## 📁 Structure des Fichiers

```
~/roadmap_devops/phase1/bash/scripts/
├── monitoring_system.sh          # Script principal
├── monitoring_cron.log          # Logs des exécutions Cron
└── ~/logs/
    ├── monitoring.log           # Historique complet
    └── monitoring_cron.log      # Logs Cron (redirection)
```

## ⚙️ Installation et Configuration

### 1. Prérequis
```bash
# Installer sendemail
sudo apt update
sudo apt install sendemail libio-socket-ssl-perl libnet-ssleay-perl

# Vérifier l'installation
sendemail --help
```

### 2. Configuration Gmail
1. **Activer la validation à 2 facteurs** sur ton compte Google
2. **Générer un mot de passe d'application** :
   - Aller dans Paramètres Google → Sécurité
   - "Validation en 2 étapes" → "Mots de passe d'application"
   - Générer pour "Mail" et noter le mot de passe

### 3. Configuration des Secrets
```bash
# Créer le fichier de configuration sécurisé
echo 'MOT_DE_PASSE_APP="ton_mot_de_passe_application"' > ~/.monitoring_secrets
chmod 600 ~/.monitoring_secrets
```

### 4. Rendre le Script Exécutable
```bash
chmod +x monitoring_system.sh
```

## 🎮 Utilisation

### Mode Manuel
```bash
./monitoring_system.sh
```

### Mode Automatique avec Cron
```bash
# Éditer la crontab
crontab -e

# Ajouter cette ligne pour exécution tous les samedis à 10h30
30 10 * * 6 /home/ciscko/roadmap_devops/phase1/bash/scripts/monitoring_system.sh
```

## 🔧 Configuration des Seuils

Modifier les variables dans le script :
```bash
SEUIL_CPU=40    # Alerte si CPU > 40%
SEUIL_RAM=75    # Alerte si RAM > 75%  
SEUIL_DISK=80   # Alerte si Disque > 80%
```

## 📧 Configuration Email

Modifier les variables dans le script :
```bash
EXPEDITEUR="ton_email@gmail.com"
DESTINATAIRE="email_destinataire@gmail.com"
```
## 🔍 Monitoring des Logs

### Vérifier les logs Cron
```bash
tail -f ~/logs/monitoring_cron.log
```

### Vérifier l'historique des alertes
```bash
tail -f ~/logs/monitoring.log
```

### Vérifier les exécutions Cron
```bash
grep CRON /var/log/syslog
```

## 🐛 Dépannage

### Problèmes Courants

**❌ Permission denied sur /var/log/**
```bash
# Utiliser le dossier personnel à la place
mkdir -p ~/logs
```

**❌ Command mail not found**
```bash
# Utiliser sendemail à la place
sudo apt install sendemail
```

**❌ SMTP Authentication failed**
- Vérifier le mot de passe d'application Gmail
- Vérifier que la validation 2 facteurs est activée

**❌ Cron n'envoie pas d'emails**
```bash
# Vérifier la redirection dans le script
exec >> ~/logs/monitoring_cron.log 2>&1
```

## 📈 Améliorations Futures

- [ ] Interface web de dashboard
- [ ] Notifications Slack en plus des emails
- [ ] Rapports hebdomadaires automatiques
- [ ] Surveillance de services spécifiques
- [ ] Configuration via fichier externe


-------------------------------------------------------------------------
# 2- Sauvegarde automatique
-------------------------------------------------------------------------