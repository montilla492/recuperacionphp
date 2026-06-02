

<?php

$host = 'localhost';
$db = 'gestion_usuarios';
$user = 'root';
$password = '';
$charset = 'utf8mb4';

$gbd = "mysql:host=$host;dbname=$db;charset=$charset";

try{

    $pdo = new PDO($gbd , $user , $password);
    echo " estas conectado";
}catch(PDOExcepcion $e){
    echo "no estas conectado". $e->getmessage();
}