# Test rapide Admin

## Étapes de test

### 1. Lancer l'application
```bash
mvn javafx:run
```

### 2. Se connecter comme admin
- Username: `admin`
- Password: `admin123`

### 3. Vérifier l'affichage
**Doit afficher :**
- ✅ "Bienvenue, Admin System !"
- ✅ Bouton "Start Game" (visible)
- ✅ Bouton "High Scores" (visible)
- ✅ Bouton "Profile" (visible)
- ✅ Bouton "Administration" (violet, visible)
- ✅ Bouton "Se déconnecter" (visible)

**Ne doit PAS afficher :**
- ❌ Menu de sélection d'utilisateur
- ❌ Bouton "Manage Players"

### 4. Tester les fonctionnalités admin
1. **Cliquer sur "High Scores"** → Doit afficher le tableau avec bouton "Supprimer"
2. **Cliquer sur "Administration"** → Doit afficher la gestion des utilisateurs
3. **Dans la gestion des utilisateurs** → Tester filtres et actions

### 5. Logs de debug
Vérifier dans la console les messages :
```
=== DEBUG initialize ===
btnScores: OK
btnAdminPanel: OK
...
User isAdmin: true
Admin panel button - visible: true, managed: true
```

Si les boutons ne s'affichent pas, vérifier les logs pour identifier le problème.