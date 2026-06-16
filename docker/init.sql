-- Ce fichier est exécuté automatiquement au premier démarrage de MySQL

CREATE USER IF NOT EXISTS 'etudiant'@'%' IDENTIFIED BY 'etudiant123';
GRANT ALL PRIVILEGES ON studentdb.* TO 'etudiant'@'%';
FLUSH PRIVILEGES;

CREATE DATABASE IF NOT EXISTS studentdb;
USE studentdb;

CREATE TABLE IF NOT EXISTS students (
    id      BIGINT       AUTO_INCREMENT PRIMARY KEY,
    nom     VARCHAR(100) NOT NULL,
    prenom  VARCHAR(100) NOT NULL,
    email   VARCHAR(100) NOT NULL,
    filiere VARCHAR(100) NOT NULL
);

-- Quelques étudiants de test
INSERT INTO students (nom, prenom, email, filiere) VALUES
    ('Benali',  'Ahmed',  'ahmed@example.com',  'Informatique'),
    ('Moukrim', 'Sara',   'sara@example.com',   'Mathématiques'),
    ('Tazi',    'Karim',  'karim@example.com',  'Physique');
