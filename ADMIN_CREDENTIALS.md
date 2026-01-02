# Identifiants de connexion

## Compte Administrateur
- **Username:** `admin`
- **Mot de passe:** `admin123`
- **Email:** `admin@memorygame.com`
- **Rôle:** ADMIN

## Compte Utilisateur Test
- **Username:** `testuser`
- **Mot de passe:** `user123`
- **Email:** `test@memorygame.com`
- **Rôle:** USER

## Fonctionnalités Admin
### Interface d'accueil
- Bouton "Administration" visible uniquement pour les admins
- Accès à toutes les fonctionnalités utilisateur

### Gestion des utilisateurs (Panneau d'administration)
- Voir la liste complète des utilisateurs
- Filtrer par rôle (USER/ADMIN)
- Activer/Désactiver des utilisateurs
- Changer le rôle des utilisateurs (USER ↔ ADMIN)
- Protection : impossible de modifier son propre rôle

### Gestion des scores
- Bouton "Supprimer" visible uniquement pour les admins
- Peut supprimer n'importe quel score
- Accès complet à tous les scores même sans avoir joué

## Fonctionnalités Utilisateur
- Peut jouer au jeu
- Peut voir ses propres scores et ceux des autres
- Ne peut pas supprimer les scores
- Ne peut pas accéder au panneau d'administration

## Mode Invité
- Accès sans inscription
- Scores non sauvegardés
- Fonctionnalités limitées
- Pas d'accès aux fonctions d'administration

## Navigation
- **Accueil** → Bouton "Administration" (admin seulement)
- **Administration** → Gestion des utilisateurs
- **Tableau des scores** → Bouton "Supprimer" (admin seulement)