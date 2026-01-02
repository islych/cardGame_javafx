# Résumé de la Distribution - Card Game

## ✅ Fichiers créés pour la distribution

### 1. JAR Exécutable
- **Fichier :** `target/cardgame-executable.jar`
- **Taille :** ~40 MB (inclut toutes les dépendances)
- **Contient :** Application + JavaFX + MySQL Connector

### 2. Package de Distribution
- **Dossier :** `distribution/`
- **Archive :** `CardGame-Distribution.zip`

#### Contenu du package :
- `cardgame-executable.jar` - L'application principale
- `CardGame.bat` - Script de lancement pour Windows
- `setup_auth_db.sql` - Script de création de la base de données
- `setup_database.bat` - Script automatique de configuration DB
- `README.txt` - Instructions pour les utilisateurs

## 🚀 Instructions pour les utilisateurs finaux

### Prérequis :
1. **Java 21 ou supérieur** installé
2. **MySQL** installé et configuré

### Installation :
1. Extraire `CardGame-Distribution.zip`
2. Exécuter `setup_database.bat` pour configurer la base de données
3. Double-cliquer sur `CardGame.bat` pour lancer l'application

## 🛠️ Scripts de développement créés

- `build_jar.bat` - Construit le JAR exécutable
- `run_app.bat` - Teste le JAR localement avec gestion JavaFX
- `create_distribution.bat` - Crée le package complet de distribution
- `package_for_distribution.bat` - Crée l'archive ZIP finale

## ⚠️ Notes importantes

### Pour les utilisateurs :
- Java 21+ est requis (pas de versions antérieures)
- MySQL doit être installé et en cours d'exécution
- Le script `CardGame.bat` gère automatiquement le lancement

### Pour le développeur :
- Le JAR inclut toutes les dépendances (fat JAR)
- JavaFX est intégré pour Windows
- La configuration MySQL est incluse dans le package

## 🎯 Utilisation

### Pour créer une nouvelle distribution :
```batch
create_distribution.bat
package_for_distribution.bat
```

### Pour tester localement :
```batch
build_jar.bat
run_app.bat
```

## 📦 Taille et Performance

- **JAR final :** ~40 MB
- **Archive ZIP :** ~40 MB
- **Temps de démarrage :** ~3-5 secondes
- **Mémoire requise :** ~200 MB RAM

L'application est maintenant prête pour la distribution !