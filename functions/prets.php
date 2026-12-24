<?php

fuction getPrets($pdo)
{
    $sql = "SELECT * FROM prets ORDER BY date_sortie DESC";

    $stmt = $pdo->query($sql);

    return $stmt->fetchAll();
}