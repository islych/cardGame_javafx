@echo off
echo Configuration de la base de données Memory Game...
echo.
echo ATTENTION: Ce script va supprimer et recréer la base de données 'memory_game'
echo Assurez-vous que MySQL est démarré et que vous avez les droits d'administration.
echo.
pause

echo Exécution du script SQL...
mysql -u root -p < setup_auth_db.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✓ Base de données configurée avec succès !
    echo.
    echo Identifiants créés :
    echo - Admin: username=admin, password=admin123
    echo - User:  username=testuser, password=user123
    echo.
) else (
    echo.
    echo ✗ Erreur lors de la configuration de la base de données
    echo Vérifiez que MySQL est démarré et que vous avez les bons droitils
    echo.
)

pause