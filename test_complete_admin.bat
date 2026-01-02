@echo off
echo ========================================
echo Test complet des fonctionnalités admin
echo ========================================
echo.

echo 1. Mise à jour de la base de données...
mysql -u root -p < update_passwords.sql
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR: Impossible de mettre à jour la base de données
    pause
    exit /b 1
)
echo ✓ Base de données mise à jour

echo.
echo 2. Compilation du projet...
call mvn clean compile
if %ERRORLEVEL% NEQ 0 (
    echo ERREUR: Compilation échouée
    pause
    exit /b 1
)
echo ✓ Compilation réussie

echo.
echo 3. Lancement de l'application...
echo.
echo INSTRUCTIONS DE TEST:
echo - Se connecter avec: admin / admin123
echo - Vérifier que les boutons "High Scores" et "Administration" sont visibles
echo - Tester la suppression de scores
echo - Tester la gestion des utilisateurs
echo.
echo Appuyez sur une touche pour lancer l'application...
pause

call mvn javafx:run