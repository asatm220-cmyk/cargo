# cargo

## Gestion d'une base de données e-commerce

---

**Créateur :** ABOMKANOU SATNA MACDONALD  
**Alias :** asatm220  
**Date :** 18/12/2026

---

## I. Description du projet

Il s'agit d'un projet de gestion de base de données pour un site e-commerce.

La base de données est nommée **cargo**, en référence au gestionnaire de paquets du langage Rust.

### Pourquoi le nom « cargo » ?

Le nom **cargo** a été choisi par référence au gestionnaire de paquets du langage Rust. Ce choix permet de donner une identité au projet et d'éviter qu'il reste anonyme.

### Objectif à long terme

Le projet **cargo** a pour ambition de devenir une base de données complète écrite en **Rust**, réutilisable dans des applications web modernes grâce à l'écosystème Rust :

- **Tokio** — moteur asynchrone pour les opérations non bloquantes
- **Axum** — framework web pour exposer la base via une API HTTP
- **SQLx** — accès SQL asynchrone, vérifié à la compilation

À terme, la base **cargo** ne sera plus seulement un script SQL : elle deviendra un véritable composant Rust réutilisable, publiable et open source.

---

## II. Modèle Relationnel de Données (MRD)

Le MRD présente les tables, les clés primaires (PK), les clés étrangères (FK) et les relations entre les différentes entités de la base cargo.

---

## III. Modèle Logique de Données (MLD)

Le MLD traduit le MRD en un schéma logique avec les cardinalités (1,1 / 0,N) et les relations entre entités.

---

## IV. Script SQL et structure de la base

La base **cargo** contient 8 tables :

- ADRESSE
- CATEGORIE
- CLIENT
- COMMANDE
- LIVRAISON
- PAIEMENT
- PRODUIT
- STOCK

Le script complet est disponible dans le fichier `databas_ecargo.sql`.

---

## V. Démonstration des requêtes

### 1. Vérification des clients

```sql
SELECT * FROM CLIENT;
