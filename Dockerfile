# Étape 1 : On part de l'image officielle de PHP 8.2 avec le serveur web Apache déjà intégré
FROM php:8.2-apache

# Étape 2 : Par défaut, PHP dans Docker n'a pas le pilote MySQL pour PDO.
# Cette commande installe l'extension "pdo_mysql" indispensable pour parler à MySQL.
RUN docker-php-ext-install pdo pdo_mysql
