@echo off
echo ========================================
echo Test du JAR executable
echo ========================================

if not exist "target\cardgame-executable.jar" (
    echo ERREUR: Le fichier JAR n'existe pas !
    echo Executez d'abord build_jar.bat
    pause
    exit /b 1
)

echo Lancement de l'application...
java -jar target\cardgame-executable.jar

pause