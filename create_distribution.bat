@echo off
echo ========================================
echo Creation du package de distribution
echo ========================================

REM Nettoyer et construire
echo Etape 1: Construction du JAR...
call build_jar.bat

if not exist "target\cardgame-executable.jar" (
    echo ERREUR: Echec de la construction du JAR
    pause
    exit /b 1
)

REM Créer le dossier de distribution
echo.
echo Etape 2: Creation du package de distribution...
if exist "distribution" rmdir /s /q distribution
mkdir distribution

REM Copier le JAR
copy "target\cardgame-executable.jar" "distribution\"

REM Créer le script de lancement pour les utilisateurs
echo @echo off > "distribution\CardGame.bat"
echo echo ======================================== >> "distribution\CardGame.bat"
echo echo       Lancement de Card Game >> "distribution\CardGame.bat"
echo echo ======================================== >> "distribution\CardGame.bat"
echo echo. >> "distribution\CardGame.bat"
echo echo Verification de Java... >> "distribution\CardGame.bat"
echo java -version ^>nul 2^>^&1 >> "distribution\CardGame.bat"
echo if %%ERRORLEVEL%% NEQ 0 ^( >> "distribution\CardGame.bat"
echo     echo ERREUR: Java n'est pas installe ou non trouve dans PATH >> "distribution\CardGame.bat"
echo     echo Veuillez installer Java 21 ou superieur >> "distribution\CardGame.bat"
echo     pause >> "distribution\CardGame.bat"
echo     exit /b 1 >> "distribution\CardGame.bat"
echo ^) >> "distribution\CardGame.bat"
echo echo. >> "distribution\CardGame.bat"
echo echo Lancement de l'application... >> "distribution\CardGame.bat"
echo java -jar cardgame-executable.jar >> "distribution\CardGame.bat"
echo if %%ERRORLEVEL%% NEQ 0 ^( >> "distribution\CardGame.bat"
echo     echo. >> "distribution\CardGame.bat"
echo     echo ERREUR: Impossible de lancer l'application >> "distribution\CardGame.bat"
echo     echo Verifiez que Java 21+ est installe >> "distribution\CardGame.bat"
echo ^) >> "distribution\CardGame.bat"
echo pause >> "distribution\CardGame.bat"

REM Copier les fichiers de base de données
copy "setup_auth_db.sql" "distribution\"
copy "setup_database.bat" "distribution\"

REM Créer le fichier README pour les utilisateurs
echo # Card Game - Installation et Utilisation > "distribution\README.txt"
echo. >> "distribution\README.txt"
echo ## Prerequis >> "distribution\README.txt"
echo 1. Java 21 ou superieur doit etre installe >> "distribution\README.txt"
echo 2. MySQL doit etre installe et configure >> "distribution\README.txt"
echo. >> "distribution\README.txt"
echo ## Installation >> "distribution\README.txt"
echo 1. Extraire tous les fichiers dans un dossier >> "distribution\README.txt"
echo 2. Executer setup_database.bat pour configurer la base de donnees >> "distribution\README.txt"
echo 3. Double-cliquer sur CardGame.bat pour lancer l'application >> "distribution\README.txt"
echo. >> "distribution\README.txt"
echo ## Problemes courants >> "distribution\README.txt"
echo - Si Java n'est pas trouve: installer Java 21+ et l'ajouter au PATH >> "distribution\README.txt"
echo - Si la base de donnees ne fonctionne pas: verifier MySQL et executer setup_database.bat >> "distribution\README.txt"
echo. >> "distribution\README.txt"
echo ## Support >> "distribution\README.txt"
echo En cas de probleme, verifiez que: >> "distribution\README.txt"
echo - Java 21+ est installe >> "distribution\README.txt"
echo - MySQL est en cours d'execution >> "distribution\README.txt"
echo - La base de donnees a ete creee avec setup_database.bat >> "distribution\README.txt"

echo.
echo ========================================
echo Package de distribution cree !
echo ========================================
echo Dossier: distribution\
echo.
echo Contenu:
echo - cardgame-executable.jar (application)
echo - CardGame.bat (lanceur)
echo - setup_auth_db.sql (base de donnees)
echo - setup_database.bat (configuration DB)
echo - README.txt (instructions)
echo.
echo Les utilisateurs peuvent maintenant:
echo 1. Copier le dossier 'distribution' sur leur machine
echo 2. Executer setup_database.bat
echo 3. Double-cliquer sur CardGame.bat
echo.

pause