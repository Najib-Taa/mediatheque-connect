# PHP + PDO + MySQL + Docker — Exemple d'Authentification (Débutants)

Ce dépôt contient l'exemple complet réalisé pendant le **Live Coding** : une petite application PHP connectée à une base de données MySQL avec **PDO**, une gestion de **session** (`login`, page protégée `index`, `logout`), **Docker Compose**, **phpMyAdmin**, ainsi que les **4 slides interactifs** du cours.

---

## Structure du projet

```text
php-pdo-docker-demo/
├── Dockerfile              # Ajoute l'extension pdo_mysql à PHP 8.2 + Apache
├── docker-compose.yml      # Lance les 3 conteneurs (web, db, phpmyadmin)
├── init.sql                # Crée la table "users" + 1 utilisateur de test
├── slides/
│   └── index.html          # Présentation interactive (4 slides + animations)
└── src/
    ├── db.php              # Connexion sécurisée à MySQL avec PDO
    ├── login.php           # Formulaire de connexion + requête préparée + session
    ├── index.php           # Page protégée (affiche le nom de l'utilisateur connecté)
    └── logout.php          # Déconnexion (suppression de la session)
```

---

## Prérequis

* [Docker Desktop](https://www.docker.com/products/docker-desktop/) installé et lancé.

---

## Lancer le projet en 2 étapes

### 1. Cloner le dépôt et ouvrir le dossier

```bash
git clone https://github.com/AmineDevF/php-pdo-docker-demo.git
cd php-pdo-docker-demo
```

### 2. Démarrer les conteneurs Docker

```bash
docker compose up -d --build
```

---

## Accéder aux services

| Service | URL | Identifiants |
| :--- | :--- | :--- |
| **Application PHP** | http://localhost:8080 | Utilisateur : `amine` / Mot de passe : `123456` |
| **phpMyAdmin** | http://localhost:8081 | Utilisateur : `app_user` / Mot de passe : `app_password` *(ou `root` / `root`)* |
| **Slides du cours (en ligne)** | https://aminedevf.github.io/php-pdo-docker-demo/ | Raccourcis : `←` / `→` pour naviguer, `Espace` pour Pause/Lecture, `F11` plein écran |
| **Slides du cours (local)** | Ouvrir `slides/index.html` dans votre navigateur | Fonctionne aussi hors-ligne (avec Tailwind CDN) |

---

## Ce que vous apprenez dans cet exemple

1. **PHP côté serveur** : le code PHP est exécuté par Apache avant d'envoyer du HTML au navigateur.
2. **Docker Compose & ports** :
   * `"8080:80"` = port `8080` sur votre PC → port `80` à l'intérieur du conteneur `web`.
   * Chaque conteneur est isolé : `web` et `phpmyadmin` peuvent tous deux écouter sur leur propre port `80` interne.
3. **Connexion PDO (`src/db.php`)** :
   * L'hôte MySQL dans Docker est **`db`** (le nom du service), et **non** `localhost`.
4. **Les 3 réflexes sécurité** :
   * **Requêtes préparées** (`$pdo->prepare(...)`) → protection contre les injections SQL.
   * **Mots de passe hachés** (`password_hash()` / `password_verify()`) → jamais stockés en clair.
   * **Échappement HTML** (`htmlspecialchars()`) → protection contre les failles XSS.

---

## Commandes utiles & dépannage

```bash
# Arrêter les conteneurs
docker compose down

# Réinitialiser complètement la base de données (ex: après modification de init.sql)
docker compose down -v
docker compose up -d --build
```

> **Port `8080` déjà occupé ?** Dans `docker-compose.yml`, modifiez uniquement le port **à gauche** (par exemple `"8090:80"`), gardez toujours `:80` à droite, puis relancez `docker compose up -d`.
