<?php

function getAdherents($pdo)
{
    $sql = "SELECT * FROM adherents ORDER BY nom ASC";

    $stmt = $pdo->query($sql);

    return $stmt->fetchAll();
}