@echo off
echo ========================================
echo Lancement de Card Game
echo ========================================

if not exist "target\cardgame-executable.jar" (
    echo ERREUR: Le fichier JAR n'existe pas !
    echo Executez d'abord build_jar.bat
    pause
    exit /b 1
)

echo Lancement de l'application avec JavaFX...

REM Essayer d'abord sans modules explicites (si JavaFX est dans le JDK)
java -jar target\cardgame-executable.jar 2>nul

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo JavaFX non trouve dans le JDK, tentative avec modules explicites...
    
    REM Chercher JavaFX dans les emplacements communs
    set JAVAFX_PATH=
    
    if exist "%JAVA_HOME%\lib\javafx.base.jar" (
        set JAVAFX_PATH=%JAVA_HOME%\lib
    ) else if exist "C:\Program Files\Java\javafx-21\lib" (
        set JAVAFX_PATH=C:\Program Files\Java\javafx-21\lib
    ) else if exist "javafx-21\lib" (
        set JAVAFX_PATH=javafx-21\lib
    )
    
    if defined JAVAFX_PATH (
        echo JavaFX trouve dans: %JAVAFX_PATH%
        java --module-path "%JAVAFX_PATH%" --add-modules javafx.controls,javafx.fxml -jar target\cardgame-executable.jar
    ) else (
        echo.
        echo ERREUR: JavaFX non trouve !
        echo.
        echo Solutions possibles:
        echo 1. Installer un JDK qui inclut JavaFX
        echo 2. Telecharger JavaFX SDK depuis: https://openjfx.io/
        echo 3. Utiliser un JDK plus recent avec JavaFX integre
        echo.
    )
)

pause