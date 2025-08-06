<?php
require __DIR__ . '/config.php';

$dsn = sprintf('pgsql:host=%s;port=%s;dbname=%s', DB_HOST, DB_PORT, DB_NAME);
try {
    $pdo = new PDO($dsn, DB_USER, DB_PASS);
    echo 'Conexão com o banco de dados estabelecida com sucesso!!!<br>';

    // Listar registros para confirmar seed
    $stmt = $pdo->query("SELECT id, nome, tutor FROM cachorros ORDER BY id");
    echo '<ul>';
    while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
        echo sprintf('<li>#%d: %s (Tutor: %s)</li>', $row['id'], $row['nome'], $row['tutor']);
    }
    echo '</ul>';

    
} catch (PDOException $e) {
    echo 'Falha na conexão: ' . $e->getMessage();
}