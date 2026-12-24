<?php

$config = require __DIR__ . '/../config/database.local.php';
// DSN = Data Source Name
$dsn = "mysql:host={$config['host']};
        dbname={$config['dbname']};
        charset=utf8mb4"; 
// PDO = PHP Data Objects
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
];

try {
    $pdo = new PDO(
        $dsn,
        $config['username'],
        $config['password'],
        $options
    );
} catch (PDOException $e) {
    error_log($e->getMessage());
    die("Une erreur est survenue lors de la connexion à la base de données.");
}

