<?php

function getOuvrages($pdo)
{
    $sql = "SELECT * FROM ouvrages ORDER BY titre ASC";

    $stmt = $pdo->query($sql); // stmt = statement

    return $stmt->fetchAll();
}