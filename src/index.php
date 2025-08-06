<?php
require __DIR__ . '/config.php';

$dsn = sprintf('pgsql:host=%s;port=%s;dbname=%s', DB_HOST, DB_PORT, DB_NAME);

try {
    $pdo = new PDO($dsn, DB_USER, DB_PASS);
    echo 'Conexão com o banco de dados estabelecida com sucesso!';
} catch (PDOException $e) {
    echo 'Falha na conexão: ' . $e->getMessage();
}