-- Base de données de la plateforme e-learning (MySQL 8)
-- Utilisation : mysql -u root -p < sql/schema.sql

DROP DATABASE IF EXISTS elearning;
CREATE DATABASE elearning CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE elearning;

CREATE TABLE utilisateur (
    id               BIGINT AUTO_INCREMENT PRIMARY KEY,
    nom              VARCHAR(60)  NOT NULL,
    prenom           VARCHAR(60)  NOT NULL,
    email            VARCHAR(120) NOT NULL UNIQUE,
    mot_de_passe     VARCHAR(255) NOT NULL,
    role             ENUM('ETUDIANT','PROF','ADMIN') NOT NULL DEFAULT 'ETUDIANT',
    date_inscription DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actif            BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE parcours (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    titre         VARCHAR(150) NOT NULL,
    description   TEXT,
    niveau        ENUM('DEBUTANT','INTERMEDIAIRE','AVANCE') NOT NULL DEFAULT 'DEBUTANT',
    publie        BOOLEAN NOT NULL DEFAULT FALSE,
    date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_prof       BIGINT NOT NULL,
    FOREIGN KEY (id_prof) REFERENCES utilisateur(id)
);

CREATE TABLE micro_cours (
    id            BIGINT AUTO_INCREMENT PRIMARY KEY,
    titre         VARCHAR(150) NOT NULL,
    contenu       TEXT,
    ordre         INT NOT NULL,
    duree_minutes INT NOT NULL DEFAULT 5,
    id_parcours   BIGINT NOT NULL,
    FOREIGN KEY (id_parcours) REFERENCES parcours(id) ON DELETE CASCADE
);

CREATE TABLE ressource (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    nom_fichier    VARCHAR(255) NOT NULL,
    type_mime      VARCHAR(100),
    chemin         VARCHAR(255) NOT NULL,
    id_micro_cours BIGINT NOT NULL,
    FOREIGN KEY (id_micro_cours) REFERENCES micro_cours(id) ON DELETE CASCADE
);

CREATE TABLE quiz (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    titre          VARCHAR(150) NOT NULL,
    note_reussite  INT NOT NULL DEFAULT 70,
    duree_minutes  INT NOT NULL DEFAULT 10,
    id_micro_cours BIGINT NOT NULL,
    FOREIGN KEY (id_micro_cours) REFERENCES micro_cours(id) ON DELETE CASCADE
);

CREATE TABLE question (
    id      BIGINT AUTO_INCREMENT PRIMARY KEY,
    enonce  VARCHAR(500) NOT NULL,
    points  INT NOT NULL DEFAULT 1,
    id_quiz BIGINT NOT NULL,
    FOREIGN KEY (id_quiz) REFERENCES quiz(id) ON DELETE CASCADE
);

CREATE TABLE choix (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY,
    texte       VARCHAR(255) NOT NULL,
    correct     BOOLEAN NOT NULL DEFAULT FALSE,
    id_question BIGINT NOT NULL,
    FOREIGN KEY (id_question) REFERENCES question(id) ON DELETE CASCADE
);

CREATE TABLE inscription (
    id               BIGINT AUTO_INCREMENT PRIMARY KEY,
    date_inscription DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_utilisateur   BIGINT NOT NULL,
    id_parcours      BIGINT NOT NULL,
    UNIQUE (id_utilisateur, id_parcours),
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id),
    FOREIGN KEY (id_parcours) REFERENCES parcours(id) ON DELETE CASCADE
);

CREATE TABLE progression (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    statut         ENUM('NON_COMMENCE','EN_COURS','TERMINE') NOT NULL DEFAULT 'NON_COMMENCE',
    date_maj       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    id_utilisateur BIGINT NOT NULL,
    id_micro_cours BIGINT NOT NULL,
    UNIQUE (id_utilisateur, id_micro_cours),
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id),
    FOREIGN KEY (id_micro_cours) REFERENCES micro_cours(id) ON DELETE CASCADE
);

CREATE TABLE tentative (
    id             BIGINT AUTO_INCREMENT PRIMARY KEY,
    note           DOUBLE NOT NULL,
    reussi         BOOLEAN NOT NULL,
    date_passage   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_utilisateur BIGINT NOT NULL,
    id_quiz        BIGINT NOT NULL,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id),
    FOREIGN KEY (id_quiz) REFERENCES quiz(id) ON DELETE CASCADE
);

-- compte de l'application (même valeurs que dans persistence.xml)
CREATE USER IF NOT EXISTS 'elearning'@'localhost' IDENTIFIED BY 'elearning';
GRANT ALL PRIVILEGES ON elearning.* TO 'elearning'@'localhost';
