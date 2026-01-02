-- Script pour mettre à jour les mots de passe des utilisateurs existants
USE memory_game;

-- Mettre à jour le mot de passe de l'admin (admin123)
UPDATE users 
SET password_hash = '04Kl9hHLs2t2KkrVozVzWTVM7ia0wQAZPxD6drTq7TOrV1Kks6XbnHbU0/LPmn+j'
WHERE username = 'admin';

-- Mettre à jour le mot de passe de l'utilisateur test (user123)
UPDATE users 
SET password_hash = 'wHubjddKN1UaghSLkNpQMWPnMmJVUKq/xX50vy4Cc4HviTGo2hxdh6PqjtymxBmw'
WHERE username = 'testuser';

-- Vérifier les mises à jour
SELECT username, role, email, 
       CASE 
           WHEN password_hash IS NOT NULL THEN 'Hash défini' 
           ELSE 'Pas de hash' 
       END as password_status
FROM users;