# Documentation du Système d'Authentification - Memory Game

## Vue d'ensemble

Le système d'authentification a été intégré avec succès dans l'application JavaFX Memory Game, permettant aux utilisateurs de se connecter, s'inscrire et jouer en mode invité.

## Fonctionnalités Implémentées

### 1. **Authentification Complète**
- ✅ Connexion avec nom d'utilisateur et mot de passe
- ✅ Inscription de nouveaux utilisateurs
- ✅ Mode invité (sans inscription)
- ✅ Déconnexion sécurisée
- ✅ Hachage sécurisé des mots de passe (SHA-256 + salt)

### 2. **Gestion des Utilisateurs**
- ✅ Profils utilisateur avec prénom, nom, username, email
- ✅ Validation en temps réel des données d'inscription
- ✅ Vérification de disponibilité des noms d'utilisateur et emails
- ✅ Gestion des utilisateurs actifs/inactifs

### 3. **Interface Utilisateur**
- ✅ Écran de connexion moderne et intuitif
- ✅ Écran d'inscription avec validation en temps réel
- ✅ Interface d'accueil adaptée selon le mode (authentifié/invité)
- ✅ Boutons de déconnexion et gestion de profil

### 4. **Sécurité**
- ✅ Hachage des mots de passe avec salt aléatoire
- ✅ Validation côté client et serveur
- ✅ Protection contre les injections SQL
- ✅ Gestion sécurisée des sessions

## Architecture Technique

### Modèles de Données

#### User.java (Mis à jour)
```java
- int id
- String firstName, lastName
- String username (unique)
- String passwordHash
- String email (unique, optionnel)
- boolean isActive
- LocalDateTime lastLogin, createdAt
- List<Score> scores (relation 1:N)
```

#### Nouvelles Classes
- **AuthenticationService** : Logique d'authentification
- **PasswordUtils** : Utilitaires de hachage sécurisé
- **UserAuthDAO** : Accès aux données d'authentification

### Contrôleurs

#### LoginController
- Gestion de la connexion utilisateur
- Mode invité
- Validation des champs
- Redirection après authentification

#### RegisterController
- Inscription de nouveaux utilisateurs
- Validation en temps réel
- Vérification de disponibilité
- Feedback utilisateur

#### HomeController (Mis à jour)
- Adaptation selon le mode utilisateur
- Gestion de la déconnexion
- Interface différenciée invité/authentifié

### Base de Données

#### Nouvelle Structure
```sql
users (
    id, first_name, last_name, username, 
    password_hash, email, is_active, 
    last_login, created_at, updated_at
)

scores (
    id, user_id, theme_id, attempts, 
    time_seconds, played_at
)
```

#### Vues Utiles
- `user_scores` : Scores avec informations utilisateur
- `best_scores` : Meilleurs scores par utilisateur/thème

## Flux d'Utilisation

### 1. **Démarrage de l'Application**
```
Main.java → Vérification session → login.fxml ou home.fxml
```

### 2. **Connexion**
```
login.fxml → LoginController → AuthenticationService → home.fxml
```

### 3. **Inscription**
```
register.fxml → RegisterController → AuthenticationService → login.fxml
```

### 4. **Mode Invité**
```
login.fxml → "Mode Invité" → home.fxml (interface simplifiée)
```

### 5. **Jeu**
```
home.fxml → game.fxml → Score sauvegardé (si authentifié) → scoreboard.fxml
```

## Configuration et Installation

### 1. **Base de Données**
Exécuter le script `create_db_auth.sql` pour créer la structure complète :
```bash
mysql -u root -p < create_db_auth.sql
```

### 2. **Dépendances**
Aucune nouvelle dépendance requise - utilise les bibliothèques Java standard.

### 3. **Configuration**
Mettre à jour `MySQLConnection.java` avec vos paramètres de base de données.

## Sécurité Implémentée

### 1. **Hachage des Mots de Passe**
- Algorithme SHA-256
- Salt aléatoire de 16 bytes
- Stockage combiné (salt + hash) en Base64

### 2. **Validation des Données**
- Longueur minimale des mots de passe (6 caractères)
- Format email valide
- Nom d'utilisateur unique (3-50 caractères)
- Caractères autorisés : lettres, chiffres, _, ., -

### 3. **Protection Base de Données**
- Requêtes préparées (PreparedStatement)
- Validation côté serveur
- Gestion des erreurs SQL

## Modes d'Utilisation

### Mode Authentifié
- Connexion requise
- Scores sauvegardés
- Profil utilisateur
- Historique des parties

### Mode Invité
- Accès immédiat
- Scores non sauvegardés
- Interface simplifiée
- Possibilité de se connecter à tout moment

## Gestion des Erreurs

### Connexion
- Nom d'utilisateur/mot de passe incorrect
- Compte désactivé
- Erreurs de base de données

### Inscription
- Nom d'utilisateur déjà pris
- Email déjà utilisé
- Données invalides
- Erreurs de sauvegarde

### Navigation
- Session expirée
- Utilisateur non trouvé
- Redirection automatique vers la connexion

## Extensibilité

### Fonctionnalités Futures Possibles
- Récupération de mot de passe par email
- Authentification à deux facteurs
- Connexion via réseaux sociaux
- Rôles et permissions (admin/utilisateur)
- Historique détaillé des connexions

### Points d'Extension
- `AuthenticationService` : Nouvelles méthodes d'auth
- `UserAuthDAO` : Requêtes avancées
- Nouveaux contrôleurs pour fonctionnalités admin
- API REST pour authentification externe

## Tests Recommandés

### Tests Unitaires
- `PasswordUtils` : Hachage et vérification
- `AuthenticationService` : Logique d'authentification
- `UserAuthDAO` : Opérations base de données

### Tests d'Interface
- Flux de connexion complet
- Validation des formulaires
- Navigation entre écrans
- Mode invité vs authentifié

### Tests de Sécurité
- Tentatives de connexion multiples
- Injection SQL
- Validation des données
- Gestion des sessions

## Conclusion

Le système d'authentification est maintenant complètement intégré et fonctionnel. Il offre :

- **Sécurité** : Hachage des mots de passe, validation des données
- **Flexibilité** : Mode authentifié et mode invité
- **Extensibilité** : Architecture modulaire pour futures améliorations
- **Utilisabilité** : Interface intuitive et validation en temps réel

L'application est prête pour la production avec un système d'authentification robuste et sécurisé.