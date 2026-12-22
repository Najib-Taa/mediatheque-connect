-- =========================================================================
-- Script exécuté automatiquement par MySQL au tout premier démarrage Docker
-- =========================================================================

-- 1. On sélectionne la base de données créée par docker-compose.yml
USE app_db;

-- 2. Création d'une seule table simple : "users"
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,         -- Identifiant unique (1, 2, 3...)
    username VARCHAR(50) NOT NULL UNIQUE,      -- Nom d'utilisateur (obligatoire et unique)
    password VARCHAR(255) NOT NULL             -- Mot de passe HACHÉ (jamais en clair !)
);

-- 3. Insertion d'un utilisateur de test pour le live coding :
--    Identifiant  : amine
--    Mot de passe : 123456
--    Note : Le hash ci-dessous a été généré en PHP avec : password_hash('123456', PASSWORD_DEFAULT)
INSERT INTO users (username, password)
VALUES ('amine', '$2y$10$zMgcm80HyCaoPre1w/fWW.Opw1JB5HV92e90.apbiHkAY3DIu6/ey');
