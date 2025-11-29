<?php 
// O Elastic Beanstalk define estas variáveis para você
$servename = getenv('RDS_HOSTNAME');
$username  = getenv('RDS_USERNAME');
$password  = getenv('RDS_PASSWORD');
$bdname    = getenv('RDS_DB_NAME');
$port      = getenv('RDS_PORT'); // Opcional, mas útil

// Se as variáveis de ambiente não foram definidas no EB, use valores padrões ou de fallback.
if (!$servename) {
    // Valores de fallback (só se você não usar o ambiente EB/RDS)
    $servename = "conexao-rds.c1eu8am0q7hz.us-east-1.rds.amazonaws.com";
    $username = "admin";
    $password = "admin12345678";
    $bdname = "conexao-rds";
    $port = 3306;
}

// Conexão
$conn = mysqli_connect($servename, $username, $password, $bdname, $port);

// Verificação de erro de conexão
if (!$conn) {
    // Em produção, evite mostrar o erro completo ao usuário.
    die("Falha na conexão: " . mysqli_connect_error());
}
$servename = "localhost";
$username = "root";
$password = "";
$bdname = "conexao_estagios";


$conn = mysqli_connect($servename, $username, $password, $bdname);

?>