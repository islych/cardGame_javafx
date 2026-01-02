@echo off
echo ========================================
echo Creation de l'archive de distribution
echo ========================================

if not exist "distribution" (
    echo ERREUR: Le dossier distribution n'existe pas !
    echo Executez d'abord create_distribution.bat
    pause
    exit /b 1
)

echo Creation de l'archive ZIP...

REM Utiliser PowerShell pour créer le ZIP
powershell -Command "Compress-Archive -Path 'distribution\*' -DestinationPath 'CardGame-Distribution.zip' -Force"

if exist "CardGame-Distribution.zip" (
    echo.
    echo ========================================
    echo Archive creee avec succes !
    echo ========================================
    echo Fichier: CardGame-Distribution.zip
    echo.
    echo Cette archive contient tout ce dont les utilisateurs ont besoin:
    echo - L'application (cardgame-executable.jar)
    echo - Le lanceur (CardGame.bat)
    echo - La configuration de base de donnees
    echo - Les instructions (README.txt)
    echo.
    echo Les utilisateurs doivent:
    echo 1. Extraire l'archive
    echo 2. Installer Java 21+ et MySQL
    echo 3. Executer setup_database.bat
    echo 4. Double-cliquer sur CardGame.bat
    echo.
) else (
    echo ERREUR: Impossible de creer l'archive ZIP
)

pause