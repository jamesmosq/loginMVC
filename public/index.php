<?php
// Punto de entrada principal de la aplicación
require_once '../includes/session.php';

// Obtener la página solicitada
$page = isset($_GET['page']) ? $_GET['page'] : 'login';

// Si el usuario está logueado y trata de acceder a login o register, redirigir a dashboard
if(isLoggedIn() && ($page == 'login' || $page == 'register')) {
    header("Location: index.php?page=dashboard");
    exit();
}

// Enrutar a la vista correspondiente
switch($page) {
    case 'login':
        include_once '../views/auth/login.php';
        break;

    case 'register':
        include_once '../views/auth/register.php';
        break;

    case 'dashboard':
        include_once '../views/dashboard.php';
        break;

    default:
        include_once '../views/auth/login.php';
        break;
}
?>