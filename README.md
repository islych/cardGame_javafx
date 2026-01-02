Memory Game (JavaFX)
=====================

This project is a JavaFX Memory Game built with MVC + Service + DAO pattern. It uses a MySQL database to persist scores.

Quick start (Windows PowerShell)
-------------------------------
1. Ensure you have JDK 17+ (or JDK 23 as used) and Maven installed (or use the included wrapper `mvnw.cmd`).
2. Initialize the database (MySQL must be running):

```powers****hell
mysql -u root -proot < create_db.sql
```

3. Run the application from project root:

```powershell
# compile + run
.\mvnw.cmd -DskipTests clean javafx:run
```

Resources
---------
- Place images in `src/main/resources/images/animals/` with names like `cat.png`, `dog.png`, `cow.png`, `hamester.png`.
- Optional app background: `src/main/resources/images/background.png`.
- Optional logo: `src/main/resources/images/logo.png`.

Notes
-----
- The application uses a modular setup (module `com.myapp`) and opens model packages to JavaFX as required.
- Scores are saved to MySQL `memory_game.scores` table when a game completes.

If you want additional UX polish (card flip easing, sounds, more themes), tell me which features and I will add them.