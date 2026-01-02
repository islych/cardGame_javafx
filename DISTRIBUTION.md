# Distribution de l'Application Card Game

## Création du JAR exécutable

### Étapes pour créer le JAR :

1. **Exécuter le script de construction :**
   ```
   build_jar.bat
   ```

2. **Le JAR sera créé dans :**
   ```
   target/cardgame-executable.jar
   ```

## Distribution aux utilisateurs

### Prérequis pour les utilisateurs :

1. **Java 21 ou supérieur** doit être installé
2. **JavaFX** doit être disponible (inclus dans certaines distributions Java)

### Instructions pour les utilisateurs :

1. **Télécharger le fichier :** `cardgame-executable.jar`

2. **Exécuter l'application :**
   ```
   java -jar cardgame-executable.jar
   ```

3. **Si JavaFX n'est pas disponible :**
   ```
   java --module-path /path/to/javafx/lib --add-modules javafx.controls,javafx.fxml -jar cardgame-executable.jar
   ```

## Configuration de la base de données

⚠️ **IMPORTANT :** Les utilisateurs doivent également :

1. **Installer MySQL** et créer la base de données
2. **Exécuter les scripts SQL :**
   - `setup_auth_db.sql`
   - Ou utiliser `setup_database.bat`

3. **Configurer la connexion** dans le code si nécessaire

## Alternative : Distribution avec JRE intégré

Pour une distribution plus simple, considérez utiliser :
- **jlink** pour créer une image Java personnalisée
- **jpackage** pour créer un installateur natif (.exe, .msi)

## Test local

Utilisez `run_jar.bat` pour tester le JAR localement avant distribution.