# 🛡Projet_Linux_wazuh

**Linux Secure Infrastructure Deployment**

**Debian 12 – Ubuntu 22.04 – Wazuh – YARA – DHCP – DNS – GLPI**

**Auteur :** Nadia BENBOUALI

**Formation :** MSc Cyber

**Année :** 2026–2027

---

# 

<aside>
📢

# **Introduction**

</aside>

Ce projet consiste en la conception d’une infrastructure Linux sécurisée intégrant des mécanismes avancés de détection et de réponse aux incidents.

Un serveur Debian 12 et une workstation Ubuntu ont été déployés dans un environnement virtualisé cloisonné, avec mise en place des services réseau essentiels (DHCP, DNS, GLPI) et supervision via Wazuh.

Des scénarios d’attaque (brute force SSH, dépôt de fichier malveillant) ont été simulés afin de tester la capacité du système à détecter, corréler et neutraliser automatiquement les menaces, notamment grâce à l’intégration de YARA et aux mécanismes d’Active Response.

# 1. Workstation Installation – Ubuntu Desktop

## 1.1 Configuration de la vm

- OS : Ubuntu Desktop 22.04 LTS
- RAM: 2 GB
- CPU: 2 cores
- Disk: 40 GB
- Network: Host-only (NAT au début)

## 1.2. Partitionnement du disque

Le disque a été partitionné comme suit et selon le cahier des charges :

- 512 MB – EFI System Partition
- 20 GB – Root partition (/) formatted in ext4
- 20 GB – Separate /home partition formatted in ext4
- 2 GB – Swap partition
- Capture - Disque
    
    ![Une image contenant texte, capture d’écran, logiciel, nombre Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image2.png)
    

Cette configuration permet de séparée le dossier /home,

Applications requises et installées :

- LibreOffice
- GIMP
- Web browser (Firefox)

Commande d’installation :

sudo apt install libreoffice gimp -y

Ce poste de travail est configuré pour être un client DHCP

une autre vm ubuntu server fera office de serveur DHCP

Pour ces installations te mise à jour la vm est en NAT, je la bascule en Host-only juste apres les installations

je fais un snapshot vmware à ce stade

# 2. Serveur-Infra Installation – Debian12

## 2.1 Configuration de la vm

- OS : Attention Debian 13 non compatible avec la plateforme Wazuh
    
    ![](%F0%9F%9B%A1Projet_Linux_wazuh/image4.png)
    
- RAM: 4 GB
- CPU: 2 cores
- Disk: 40 GB
- Network: 2 cartes réseau, NAT pour accès internet et Host-Only pour réseau et services internes

## 2.2 Partie GLPI

> GLPI a été installé sur le serveur Debian (infra-server) et repose sur :
> 
- Serveur web Apache2
- Base de données MariaDB
- PHP
- Hébergement dans /var/www/glpi
    
    Le service est accessible via le DNS interne : glpi.library.lan
    
    La résolution est assurée par le serveur DNS interne (BIND9) et distribuée aux clients via DHCP.
    
    GLPI est uniquement accessible sur le réseau interne (interface Host-Only), garantissant son isolation vis-à-vis du réseau externe.
    
    - Capture - GLPI
        
        ![Une image contenant texte, capture d’écran, logiciel, Icône d’ordinateur Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image5.png)
        
    

## 2.3 Partie DHCP

- Faire écouter le dhcp sur la bonne carte réseau ens36 host only
- Configurer le scope dans fichier /etc/dhcp/dhcpd.conf

- Capture - DHCP
    
    ![Une image contenant texte, Appareils électroniques, capture d’écran, logiciel Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image6.png)
    
    ![Une image contenant texte, capture d’écran, Police Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image7.png)
    
    ![Une image contenant texte, capture d’écran, Police Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image3.png)
    

**État actuel de l’infrastructure**

J’ai mis en place une architecture réseau interne basée sur deux interfaces réseau sur le serveur Debian.

Le serveur utilise :

- ens33 (NAT) : accès Internet temporaire pour l’installation des paquets et des mises à jour
- ens36 (Host-Only) : interface dédiée au réseau interne avec l’adresse IP statique 192.168.50.10/24

Tous les services internes (DHCP, DNS, GLPI) sont configurés pour fonctionner uniquement sur ens36, garantissant une isolation complète du réseau interne et évitant toute interférence avec le réseau physique (LAN).

Le serveur DHCP (isc-dhcp-server) distribue automatiquement des adresses IP dans la plage :

192.168.50.50 à 192.168.50.100

La workstation Ubuntu est configurée en adressage automatique (DHCP) et reçoit correctement une adresse IP interne (exemple : 192.168.50.51).

## 2.4 Partie BIND9

Bind9 installé sur infra-server (192.168.50.10)

Fonctionnement

- Résolution interne → gérée localement : Serveur DNS autoritaire pour library.lan
- Résolution externe → redirigée vers forwarders, (8.8.8.8, 1.1.1.1)
- DHCP distribue le DNS 192.168.50.10 aux clients

Zone configurée

Fichier :

`/etc/bind/db.library.lan`

Enregistrements :

ns.library.lan → 192.168.50.10

glpi.library.lan → 192.168.50.10

wazuh.library.lan → 192.168.50.20

- Capture - DNS
    
    ![](%F0%9F%9B%A1Projet_Linux_wazuh/image8.png)
    
    ![](%F0%9F%9B%A1Projet_Linux_wazuh/image9.png)
    

Déclaration zone

Dans /etc/bind/named.conf.local

`zone "library.lan" {`

`type master;`

`file "/etc/bind/db.library.lan";`

`};`

La connexion passe désormais par la résolution DNS

Agent → wazuh.library.lan → DNS → 192.168.50.20

## 2.5 Partie backup des fichiers de configuration :

Disque de sauvegarde dédié pour cela un second disque virtuel de 5 Go a été ajouté au serveur d’infrastructure.

Les étapes réalisées :

1. Création d’une partition (/dev/sdb1)
2. Formatage en ext4
3. Création d’un point de montage dédié :

`/mnt/backup_disk`

Le disque n’est pas monté en permanence.

Il est monté uniquement pendant l’exécution de la sauvegarde puis démonté automatiquement pour des raisons de sécurité.

- Script de sauvegarde

Un script Bash a été créé :

`/usr/local/bin/backup_services.sh`

- Contenu du script :

`#!/bin/bash`

`DATE=$(date +%F)`

`BACKUP_DIR="/mnt/backup_disk"`

`BACKUP_FILE="$BACKUP_DIR/services_backup_$DATE.tar.gz"`

`# Monter le disque de sauvegarde`

`mount /dev/sdb1 $BACKUP_DIR`

`# Vérifier que le disque est monté`

`if mountpoint -q $BACKUP_DIR; then`

`tar -czf $BACKUP_FILE \`

`/etc/dhcp \`

`/etc/bind \`

`/etc/apache2 \`

`/etc/mysql \`

`/var/www/glpi 2>/dev/null`

`echo "Backup completed: $BACKUP_FILE"`

`# Démonter le disque`

`umount $BACKUP_DIR`

`else`

`echo "Backup disk not mounted. Backup aborted."`

`fi`

- Explication du fonctionnement

Le script réalise les actions suivantes :

1. Génère un nom de fichier incluant la date du jour.
2. Monte la partition de sauvegarde.
3. Crée une archive compressée (.tar.gz) contenant :
    - La configuration DHCP
    - La configuration DNS
    - La configuration Apache
    - La configuration MariaDB
    - Le répertoire GLPI
4. Enregistre l’archive sur le disque secondaire.
5. Démonte automatiquement le disque une fois la sauvegarde terminée.
- Automatisation avec Cron

Pour rendre la sauvegarde automatique, une tâche cron a été configurée pour l’utilisateur root :

`sudo crontab -e`

Ligne ajoutée :

`0 2 * * 0 /usr/local/bin/backup_services.sh`

- Signification :

La sauvegarde s’exécute automatiquement chaque dimanche à 2h00.

## 2.6 Partie Wazuh

Une plateforme de sécurité informatique qui combine les fonctionnalités d’un SIEM et d’un XDR

Je vais

Installer l’agent sur la workstation et le serveur -infra

Tester la communication agent → manager

- On ajout la workstation comme agent

renseigner l’ip du serveur Wazuh, donner un nom à l’agent, le tableau de bord génère une commande à exécuter dans le terminal la vm agent

![Une image contenant texte, Police, capture d’écran, ligne Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image11.png)

Agent Wazuh installé

Démarrer &vérifier

`sudo systemctl daemon-reload`

`sudo systemctl enable wazuh-agent`

`sudo systemctl start wazuh-agent`

- Capture - Wazuh
    
    ![Une image contenant texte, Appareils électroniques, capture d’écran, logiciel Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image15.png)
    
    ![Une image contenant texte, capture d’écran, logiciel, Icône d’ordinateur Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image14.png)
    
    ![Une image contenant texte, capture d’écran, Police Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image12.png)
    
    ![Une image contenant texte, capture d’écran, Police, logiciel Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image10.png)
    

`sudo systemctl status wazuh-agent`

## **2.7 Partie démo Wazuh**

### 2.7.1 Active Response

- Déclencher sur tentatives SSH échouées
- Utiliser le script natif firewall-drop wazuh (légèrement custumisé)
- Bloquer l’IP attaquante automatiquement
    
    (attaque depuis la workstation vers infra-server.)
    

`sudo nano /var/ossec/etc/ossec.conf`

Dans la section <ossec_config> : voir capture

Dans la section <command> : voir capture

5760= règle Wazuh pour échecs SSH multiples (il est important que ce numéro corresponde exactement à celui du rules_id dans l’event security sur Wazuh sinon le firewall-drop ne déclenchera jamais)

timeout 300 = blocage 5 mn

Lorsqu’une tentative de brute force SSH est effectuée depuis la workstation vers le serveur infra, c’est l’agent Wazuh installé sur infra-server qui détecte les échecs d’authentification dans les logs. Cette alerte est envoyée au Wazuh manager, qui analyse l’événement et déclenche une *Active Response* (ici le script firewall-drop). Le manager envoie alors l’ordre au serveur infra d’ajouter une règle de pare-feu bloquant temporairement l’adresse IP source (celle de la workstation). Ainsi, ce n’est pas la workstation qui se bloque elle-même : c’est le serveur attaqué qui refuse désormais Toute connexion provenant de l’IP identifiée comme suspecte.

Blocage des connexions depuis la 192.168.50.51 pendant 5 mn → voir capture 

Résultat :

- Wazuh a détecté l’attaque brute force

- Active Response déclenchée, injecte une règle firewall

![](%F0%9F%9B%A1Projet_Linux_wazuh/image20.png)

- L’attaquant est réellement bloqué (pas réellement bloquée, c’est surtout les connexions vers serveur infra qui sont bloquées)

- Capture - Wazuh
    
    ![Une image contenant texte, capture d’écran, Police Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image19.png)
    
    ![Une image contenant texte, capture d’écran, Police Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image18.png)
    
    ![Une image contenant texte, Police, capture d’écran Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image17.png)
    
    ![Une image contenant texte, Police, capture d’écran Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image16.png)
    

- Explications de la régle :

La règle DROP insérée dans la chaîne INPUT bloque tous les paquets provenant de l’adresse IP attaquante avant qu’ils n’atteignent le service SSH.

Le TCP handshake ne s’établit pas, ce qui provoque un timeout de connexion au lieu d’une erreur d’authentification.

Le script par défaut de Wazuh (firewall-drop) n'était pas entièrement compatible avec mon infra. J’ai donc implémenté un script de réponse active personnalisé pour garantir un blocage réseau fiable et un déblocage automatique.

### 2.7.2 Partie Intégration de YARA avec Wazuh

- Objectifs :
- Détection d’un fichier malveillant
- Génération d’une alerte centralisée
- Suppression automatique du fichier

Pour cela, j’ai utilisé YARA pour la détection et Wazuh pour la supervision et la réponse.

Le principe de fonctionnement était le suivant :

1. YARA détecte un motif malveillant dans un fichier (détection par signature basée sur IOC)
2. L’événement est envoyé dans les logs système (syslog)
3. L’agent Wazuh collecte ce log
4. Le manager applique une règle personnalisée (règle personnalisée Wazuh ID 100100)
5. Une réponse automatique est déclenchée (Active Response)
6. Le fichier est supprimé
- Mise en place de la détection YARA

J’ai créé une règle YARA simple permettant de détecter une chaîne de caractères spécifique :

`rule Test_Malware`

`{`

`strings:`

`$a = "malicious_test_string"`

`condition:`

`$a`

`}`

Cette règle permet d’identifier un fichier contenant cette signature.

Lors du test :

echo "malicious_test_string" > /tmp/test.txt

YARA détectait correctement le fichier.

- Intégration avec Wazuh

Au lieu d’écrire dans un fichier spécifique, la sortie YARA a été envoyée vers syslog avec la commande :

sudo yara test_rule.yar /tmp/test.txt | logger -t yara

L’agent Wazuh surveille le fichier /var/log/syslog et transmet les événements au manager.

J’ai ensuite créé une règle personnalisée dans Wazuh pour détecter la signature Test_Malware et générer une alerte de niveau 10.

- Mise en place de l’Active Response

J’ai configuré une Active Response dans Wazuh afin que, lorsqu’une alerte correspondant à la règle 100100 est déclenchée, un script soit exécuté automatiquement sur l’agent.

Ce script devait :

- Lire l’alerte envoyée par Wazuh (au format JSON)
- Extraire le chemin du fichier concerné
- Supprimer le fichier
- Enregistrer l’action dans les logs
- Difficultés rencontrées
- Script initial bloqué car il attendait une entrée JSON
- Nécessité de comprendre comment Wazuh transmet les données au script

La principale difficulté a été de comprendre que Wazuh n’envoie pas simplement un argument au script, mais un objet JSON complet contenant les informations de l’alerte.

Il a donc fallu analyser (parser) ce JSON afin d’en extraire le chemin du fichier.

Cette règle permet d’identifier un fichier contenant l’IOC malicious_test_string.

![Une image contenant texte, capture d’écran, Police Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image21.png)

Régle personnalisée sur manager

![Une image contenant texte, capture d’écran, Police Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image22.png)

- Détection et suppression automatique

Création d’un fichier contenant une signature malveillante, détection par YARA puis envoi vers syslog.

La règle personnalisée Wazuh (ID 100100) déclenche une Active Response qui supprime automatiquement le fichier.

La commande ls confirme que le fichier n’existe plus.

![](%F0%9F%9B%A1Projet_Linux_wazuh/image23.png)

- Configuration de l’Active Response

![Une image contenant texte, capture d’écran, logiciel, Police Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image24.png)

Extrait du fichier ossec.conf montrant la configuration de l’Active Response associée à la règle 100100.

Cette configuration permet d’exécuter automatiquement la commande delete-file lorsqu’une détection YARA est confirmée.

- Déclaration de la commande personnalisée

![Une image contenant texte, Appareils électroniques, capture d’écran, logiciel Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image25.png)

Définition de la commande delete-file dans le fichier ossec.conf.

Cette commande exécute le script chargé de supprimer le fichier malveillant sur l’agent.

![](%F0%9F%9B%A1Projet_Linux_wazuh/image27.png)

![Une image contenant texte, Police, nombre, ligne Le contenu généré par l’IA peut être incorrect.](%F0%9F%9B%A1Projet_Linux_wazuh/image26.png)