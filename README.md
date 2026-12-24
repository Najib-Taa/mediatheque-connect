# MédiathèqueConnect

## Présentation

MédiathèqueConnect est une application web interne destinée à faciliter la gestion d'une médiathèque.

Elle permet aux bibliothécaires de consulter le catalogue, rechercher des ouvrages, enregistrer les prêts et gérer les retours. Elle permet également de gérer les ouvrages et les adhérents.

## Technologies utilisées

- **Back-end :** PHP procédural et modulaire
- **Base de données :** MySQL
- **Accès aux données :** PDO
- **Front-end :** HTML / CSS
- **Environnement local :** Laragon
- **Éditeur de code :** Visual Studio Code
- **Versionnement :** Git / GitHub

## Planning du projet — 6 jours

| Jour | Travail prévu |
|---|---|
| Jour 1 | Compréhension du brief, organisation du projet et préparation de l'environnement |
| Jour 2 | Authentification, déconnexion et consultation du catalogue |
| Jour 3 | Ajout, modification et suppression des ouvrages |
| Jour 4 | Gestion des prêts et des retours |
| Jour 5 | Sécurisation de l'application et tests manuels |
| Jour 6 | Finalisation du README, export SQL et préparation de la démonstration |

## Environnement de développement

Le projet est développé en local avec **Laragon**.

- Serveur local : Laragon
- PHP : 8.1
- Base de données : MySQL
- URL locale : http://localhost:8000/

## Base de données

La base de données utilisée est `mediatheque`.

Elle contient les tables suivantes :

- `ouvrages`
- `adherents`
- `categories`
- `ouvrage_categorie`
- `prets`
- `user`

## Objectif

Développer une application fonctionnelle, simple à utiliser et sécurisée, en respectant les exigences du brief et en utilisant PHP avec PDO.