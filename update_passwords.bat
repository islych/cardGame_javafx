@echo off
echo Mise à jour des mots de passe des utilisateurs...
echo.
echo Ce script va mettre à jour les hash des mots de passe pour :
echo - admin (mot de passe: admin123)
echo - testuser (mot de passe: user123)
echo.
pause

echo Exécution de la mise à jour...
mysql -u root -p < update_passwords.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✓ Mots de passe mis à jour avec succès !
    echo.
    echo Vous pouvez maintenant vous connecter avec :
    echo - Username: admin, Password: admin123
    echo - Username: testuser, Password: user123
    echo.
) else (
    echo.
    echo ✗ Erreur lors de la mise à jour
    echo Vérifiez que MySQL est démarré et que la base 'memory_game' existe
    echo.
)

pause