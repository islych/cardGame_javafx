@echo off
echo ========================================
echo Construction du JAR executable
echo ========================================

echo Nettoyage du projet...
call mvnw clean

echo Compilation et creation du JAR...
call mvnw package -DskipTests

if exist "target\cardgame-executable.jar" (
    echo.
    echo ========================================
    echo JAR cree avec succes !
    echo ========================================
    echo Fichier: target\cardgame-executable.jar
    echo.
    echo Pour executer l'application:
    echo java -jar target\cardgame-executable.jar
    echo.
    echo IMPORTANT: Les utilisateurs doivent avoir Java 21+ installe
    echo et JavaFX doit etre disponible sur leur systeme.
    echo.
) else (
    echo.
    echo ERREUR: La creation du JAR a echoue !
    echo Verifiez les erreurs ci-dessus.
)

pause