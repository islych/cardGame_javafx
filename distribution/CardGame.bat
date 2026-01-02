@echo off 
echo ======================================== 
echo       Lancement de Card Game 
echo ======================================== 
echo. 
echo Verification de Java... 
java -version >nul 2>&1 
if %ERRORLEVEL% NEQ 0 ( 
    echo ERREUR: Java n'est pas installe ou non trouve dans PATH 
    echo Veuillez installer Java 21 ou superieur 
    pause 
    exit /b 1 
) 
echo. 
echo Lancement de l'application... 
java -jar cardgame-executable.jar 
if %ERRORLEVEL% NEQ 0 ( 
    echo. 
    echo ERREUR: Impossible de lancer l'application 
    echo Verifiez que Java 21+ est installe 
) 
pause 
