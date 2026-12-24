# PROJECT_MAP — MédiathèqueConnect

## 1. Présentation du projet

**Nom :** MédiathèqueConnect

MédiathèqueConnect est une application web interne permettant de faciliter la gestion d'une médiathèque et le travail des bibliothécaires.

L'application permet de consulter le catalogue, rechercher des ouvrages, enregistrer les prêts et les retours, ainsi que gérer les ouvrages et sécuriser l'accès.

## 2. Technologies utilisées

- PHP 8.1 — procédural et modulaire
- MySQL — système de gestion de base de données
- PDO — connexion à la base de données
- HTML / CSS — interface utilisateur
- Laragon — environnement de développement local
- Visual Studio Code — éditeur de code
- Git et GitHub — versionnement du projet

Aucun framework PHP ne sera utilisé.

## 3. Base de données

Le projet utilise une base de données MySQL existante nommée `mediatheque`.

Entités et tables principales :

- `ouvrages`
- `adherents`
- `categories`
- `prets`
- `ouvrage_categorie`
- `user` — authentification des bibliothécaires

La table `user` existe déjà dans la base de données et contient les informations nécessaires à l'authentification.

## 4. User Stories

### US-01 — Authentification
- Se connecter avec un compte.
- Vérifier les identifiants.
- Protéger les pages avec une session.
- Se déconnecter.

### US-02 — Consulter le catalogue
- Afficher la liste des ouvrages.
- Rechercher un ouvrage par titre ou auteur.
- Afficher un message si aucun résultat n'est trouvé.

### US-03 — Ajouter un ouvrage
- Afficher un formulaire d'ajout.
- Valider les données côté serveur.
- Sélectionner une ou plusieurs catégories.
- Enregistrer l'ouvrage en base de données.
- Afficher un message de confirmation.

### US-04 — Modifier et supprimer un ouvrage
- Modifier un ouvrage avec un formulaire prérempli.
- Supprimer un ouvrage après confirmation.
- Empêcher une suppression qui compromet les prêts existants.
- Rediriger après chaque opération.

### US-05 — Gérer les prêts et les retours
- Sélectionner un adhérent et un ouvrage.
- Enregistrer un nouveau prêt.
- Calculer la date de retour prévue.
- Afficher les prêts en cours.
- Enregistrer le retour effectif sans supprimer l'historique.

### US-06 — Sécuriser l'application
- Utiliser des requêtes préparées.
- Protéger les affichages avec `htmlspecialchars`.
- Valider les données avec `filter_var`.
- Protéger les pages avec les sessions.
- Gérer les erreurs sans afficher les détails techniques.

### US-07 — Versionner et livrer le projet
- Utiliser Git et GitHub.
- Faire des commits lisibles.
- Compléter le README.
- Préparer l'export SQL.
- Remplir le journal de tests.
- Préparer une démonstration de 5 minutes.

## 5. Décisions de fonctionnement

- Un ouvrage possède un seul auteur.
- Le nombre d'exemplaires est enregistré globalement.
- La durée d'un prêt est fixée à 14 jours.
- Un prêt est autorisé uniquement si un exemplaire est disponible.
- Aucun nombre maximal de prêts actifs n'est défini.
- Un adhérent ayant des prêts liés ne peut pas être supprimé.
- Les comptes des bibliothécaires sont créés manuellement dans la base de données.
- Tous les bibliothécaires disposent des mêmes droits.
- Les adhérents et les catégories sont consultés et utilisés dans les formulaires, sans CRUD supplémentaire.

**Remarque :** ces règles constituent des décisions de conception lorsque le brief ne donne pas de règle précise.

## 6. Organisation actuelle des fichiers

```text
php-pdo-docker-demo/
│
├── src/
│   ├── db.php
│   ├── index.php
│   ├── login.php
│   └── logout.php
│
├── generate.php
├── README.md
├── PROJECT_MAP.md
└── .gitignore
```

Cette structure correspond à la base du projet existant. Elle sera adaptée progressivement selon les besoins de l'application, sans créer inutilement des fichiers ou des dossiers.

## 7. Environnement de développement

Le projet est développé en local avec **Laragon**.

- Environnement local : Laragon
- Langage : PHP 8.1.10
- Base de données : MySQL
- Accès aux données : PDO
- URL locale : `http://localhost:8000/`
- Éditeur : Visual Studio Code

Docker et PostgreSQL ne sont pas utilisés dans la configuration actuelle.

## 8. Planning de réalisation

| Étape | Travail |
|---|---|
| Jour 1 | Organisation du projet et préparation de l'environnement |
| Jour 2 | Connexion PDO, authentification et catalogue |
| Jour 3 | Ajouter, modifier et supprimer les ouvrages |
| Jour 4 | Gestion des prêts et des retours |
| Jour 5 | Sécurité et tests manuels |
| Jour 6 | Finalisation, documentation et démonstration |

## 9. Livrables

- Code source PHP sur GitHub.
- README avec les instructions d'installation.
- Export SQL de la base de données.
- CRUD fonctionnel des ouvrages et des prêts.
- Authentification fonctionnelle.
- Kanban à jour.
- Journal de tests manuels.
- Démonstration de 5 minutes.

## 10. Règles de développement

- Travailler étape par étape.
- Garder un code simple et modulaire.
- Éviter la duplication.
- Utiliser PDO et les requêtes préparées.
- Valider les données côté serveur.
- Protéger les sorties avec `htmlspecialchars`.
- Tester chaque fonctionnalité avant de passer à la suivante.
- Faire des commits réguliers et compréhensibles.