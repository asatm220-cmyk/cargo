---
theme: "ghostwire"
color_accent: "#50dcc8"
color_cursor: "#50dcc8"
color_selection: "#1c2740"
color_muted: "#3a4250"
color_selection_foreground: "#c8d2e6"
color_selection_background: "#1c2740"
color_background: "#08090d"
color_dark_background: "#090c11"
color_darker_background: "#06070c"
color_lighter_background: "#151b26"
color_foreground: "#c8d2e6"
color_dark_foreground: "#3a4250"
color_light_foreground: "#d8e1f2"
color_bright_foreground: "#e8f7f4"
color_red: "#dc5050"
color_yellow: "#dcb43c"
color_orange: "#d9792f"
color_green: "#50c878"
color_cyan: "#50dcc8"
color_blue: "#3fc4de"
color_magenta: "#9664dc"
color_brown: "#6e5a1e"
color_bright_red: "#ec6a88"
color_bright_yellow: "#fab795"
color_bright_green: "#7ee8a8"
color_bright_cyan: "#6be4e6"
color_bright_blue: "#6fb0e8"
color_bright_magenta: "#b98ae8"
---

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
