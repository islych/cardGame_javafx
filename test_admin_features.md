# Test des fonctionnalités administrateur

## Étapes de test

### 1. Préparation
```bash
# Mettre à jour la base de données
update_passwords.bat

# Lancer l'application
mvn javafx:run
```

### 2. Test connexion admin
1. Se connecter avec : `admin` / `admin123`
2. Vérifier que le message affiche "Bienvenue, Admin System !"
3. Vérifier que le bouton "Administration" est visible (violet)
4. Vérifier que la sélection d'utilisateur est masquée

### 3. Test panneau d'administration
1. Cliquer sur "Administration"
2. Vérifier l'affichage de la liste des utilisateurs
3. Tester les filtres par rôle
4. Sélectionner un utilisateur et tester :
   - Désactiver/Activer
   - Changer le rôle
5. Vérifier qu'on ne peut pas modifier son propre rôle

### 4. Test suppression de scores
1. Aller au tableau des scores
2. Vérifier que le bouton "Supprimer" est visible
3. Sélectionner un score et le supprimer
4. Vérifier que la suppression fonctionne

### 5. Test utilisateur normal
1. Se déconnecter
2. Se connecter avec : `testuser` / `user123`
3. Vérifier que :
   - Le bouton "Administration" n'est PAS visible
   - Le bouton "Supprimer" dans les scores n'est PAS visible
   - L'utilisateur peut voir les scores mais pas les supprimer

### 6. Test mode invité
1. Se déconnecter
2. Cliquer sur "Continuer en tant qu'invité"
3. Vérifier que :
   - Aucun bouton d'administration
   - Aucun bouton de suppression
   - Fonctionnalités limitées

## Résultats attendus
- ✅ Admin : Accès complet (suppression, gestion utilisateurs)
- ✅ User : Accès limité (pas de suppression, pas d'admin)
- ✅ Invité : Accès minimal (jeu seulement)