<?php

require_once 'conexion.php';

if($pdo){

    $sql = "SELECT * FROM usuarios";
    $stmt = $pdo->prepare($sql);
    $stmt->execute();
    
    $datos = $stmt->fetchAll();


    echo "
    <table border= solid 1px black>

    <tr>
        <th>Perfil</th>
        <th>Username</th>
        <th>Nombre</th>
        <th>Apellido</th>
        <th>Fecha Nacimiento</th>
        <th>Admin o  usuario</th>   
    
    </tr>   
    
    ";

    foreach($datos as $dato){
        
        $perfil = $dato['id'];
        $rutatmp = "perfil/".$perfil.".png";

        echo "
        <tr>
            <td>
                <img src=".$rutatmp.">   
            </td>
            <td>".$dato['username']."</td>
            <td>".$dato['nombre']."</td>
            <td>".$dato['apellido']."</td>
            <td>".$dato['fecha_nac']."</td>
            <td>".$dato['es_admin']."</td>   
        
        </tr>
          ";
        
        echo "</table>";
    }

}