CREATE DATABASE IF NOT EXISTS catalogue;
USE catalogue;

CREATE TABLE equipements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    type VARCHAR(100) NOT NULL,
    lieu VARCHAR(255),
    capacite INT,
    actif BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE DATABASE IF NOT EXISTS reservation;
USE reservation;

CREATE TABLE reservations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    equipement_id INT NOT NULL,
    club_id INT NOT NULL,
    date DATE NOT NULL,
    heure_debut TIME NOT NULL,
    heure_fin TIME NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE historique_reservations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    action ENUM('creation', 'annulation') NOT NULL,
    equipement_id INT NOT NULL,
    club_id INT NOT NULL,
    date DATE NOT NULL,
    heure_debut TIME NOT NULL,
    heure_fin TIME NOT NULL,
    date_action DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
