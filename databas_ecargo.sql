-- ==================================================
-- Ecreateur : ABOMKANOU SATNA MACDONALD
-- Alias : asatm220
-- Projet : cargo
-- Language :  SQL
-- Date : 18/12/2026
-- ==================================================

-- Table : CLIENT

CREATE TABLE CLIENT (
    id_client BIGINT UNSIGNED AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telephone VARCHAR(30),
    mot_de_passe VARCHAR(255) NOT NULL,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id_client)
) ;

CREATE TABLE ADRESSE (
    id_adresse BIGINT UNSIGNED AUTO_INCREMENT,
    rue VARCHAR(200) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    pays VARCHAR(100) NOT NULL,
    quartier VARCHAR(20),
    type_adresse VARCHAR(30) DEFAULT 'livraison',
    id_client BIGINT UNSIGNED NOT NULL,

    PRIMARY KEY (id_adresse),

    CONSTRAINT fk_adresse_client
        FOREIGN KEY (id_client)
        REFERENCES CLIENT(id_client)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ;


CREATE TABLE CATEGORIE (
    id_categorie BIGINT UNSIGNED AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,

    PRIMARY KEY (id_categorie)
) ;

CREATE TABLE PRODUIT (
    id_produit BIGINT UNSIGNED AUTO_INCREMENT,
    nom VARCHAR(150) NOT NULL,
    description TEXT,
    prix DECIMAL(12,2) NOT NULL,
    statut ENUM('actif', 'inactif') DEFAULT 'actif',
    id_categorie BIGINT UNSIGNED NOT NULL,

    PRIMARY KEY (id_produit),

    CONSTRAINT fk_produit_categorie
        FOREIGN KEY (id_categorie)
        REFERENCES CATEGORIE(id_categorie)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (prix >= 0)
) ;

CREATE TABLE COMMANDE (
    id_commande BIGINT UNSIGNED AUTO_INCREMENT,
    date_commande TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    statut ENUM(
        'en_attente',
        'confirmee',
        'en_preparation',
        'expediee',
        'livree',
        'annulee'
    ) DEFAULT 'en_attente',

    montant_total DECIMAL(12,2) NOT NULL DEFAULT 0,

    id_client BIGINT UNSIGNED NOT NULL,
    id_adresse BIGINT UNSIGNED NOT NULL,

    PRIMARY KEY (id_commande),

    FOREIGN KEY (id_client)
        REFERENCES CLIENT(id_client),

    FOREIGN KEY (id_adresse)
        REFERENCES ADRESSE(id_adresse),

    CHECK (montant_total >= 0)
) ;



CREATE TABLE PAIEMENT (
    id_paiement BIGINT UNSIGNED AUTO_INCREMENT,
    montant DECIMAL(12,2) NOT NULL,
    methode ENUM(
        'carte',
        'mobile_money',
        'virement',
        'especes'
    ) NOT NULL,

    statut ENUM(
        'en_attente',
        'reussi',
        'echoue',
        'rembourse'
    ) DEFAULT 'en_attente',

    date_paiement TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reference_transaction VARCHAR(150) UNIQUE,

    id_commande BIGINT UNSIGNED NOT NULL,

    PRIMARY KEY (id_paiement),

    FOREIGN KEY (id_commande)
        REFERENCES COMMANDE(id_commande),

    CHECK (montant > 0)
) ;


CREATE TABLE LIVRAISON (
    id_livraison BIGINT UNSIGNED AUTO_INCREMENT,
    transporteur VARCHAR(100),
    numero_suivi VARCHAR(150) UNIQUE,

    statut ENUM(
        'en_attente',
        'en_transit',
        'livree',
        'retournee'
    ) DEFAULT 'en_attente',

    date_expedition DATETIME,
    date_livraison DATETIME,

    id_commande BIGINT UNSIGNED NOT NULL UNIQUE,

    PRIMARY KEY (id_livraison),

    FOREIGN KEY (id_commande)
        REFERENCES COMMANDE(id_commande)
) ;

CREATE TABLE STOCK (
    id_stock BIGINT UNSIGNED AUTO_INCREMENT,
    quantite_disponible INT UNSIGNED NOT NULL DEFAULT 0,
    seuil_alerte INT UNSIGNED NOT NULL DEFAULT 5,

    id_produit BIGINT UNSIGNED NOT NULL UNIQUE,

    PRIMARY KEY (id_stock),

    FOREIGN KEY (id_produit)
        REFERENCES PRODUIT(id_produit)
);


INSERT INTO CLIENT
(nom, prenom, email, telephone, mot_de_passe)
VALUES
('Abakar', 'Ali', 'ali@example.com', '620000001', 'hash_demo_1'),
('Mahamat', 'Sara', 'sara@example.com', '620000002', 'hash_demo_2'),
('Djim', 'Moussa', 'moussa@example.com', '620000003', 'hash_demo_3');1


INSERT INTO ADRESSE
(rue, ville, pays, quartier, type_adresse, id_client)
VALUES
('Avenue Charles de Gaulle', 'N’Djamena', 'Tchad', NULL, 'livraison', 1),
('Quartier Moursal', 'N’Djamena', 'Tchad', NULL, 'livraison', 2),
('Quartier Sabangali', 'N’Djamena', 'Tchad', NULL, 'facturation', 3);

INSERT INTO CATEGORIE (nom, description)
VALUES
('Informatique', 'Ordinateurs et accessoires'),
('Telephones', 'Smartphones et accessoires'),
('Vetements', 'Mode et habillement');

INSERT INTO PRODUIT
(nom, description, prix, id_categorie)
VALUES
('Laptop HP', 'Ordinateur portable', 350000, 1),
('Samsung A16', 'Smartphone Samsung', 95000, 2),
('Clavier mecanique', 'Clavier USB', 25000, 1),
('T-shirt', 'T-shirt coton', 8000, 3);


INSERT INTO STOCK
(quantite_disponible, seuil_alerte, id_produit)
VALUES
(10, 2, 1),
(25, 5, 2),
(15, 3, 3),
(50, 10, 4);

INSERT INTO COMMANDE
(montant_total, id_client, id_adresse)
VALUES
(375000, 1, 1),
(95000, 2, 2);

SELECT
    p.id_produit,
    p.nom,
    p.prix,
    c.nom AS categorie
FROM PRODUIT p
INNER JOIN CATEGORIE c
    ON p.id_categorie = c.id_categorie;


 SELECT
        co.id_commande,
        co.date_commande,
        co.montant_total,
        cl.nom,
        cl.prenom
    FROM COMMANDE co
    INNER JOIN CLIENT cl
        ON co.id_client = cl.id_client;




 SELECT
            cl.id_client,
            cl.nom,
            cl.prenom
        FROM CLIENT cl
        LEFT JOIN COMMANDE co
            ON cl.id_client = co.id_client
        WHERE co.id_commande IS NULL;
