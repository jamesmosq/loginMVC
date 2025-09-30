<?php
session_start();

function isLoggedIn() {
    return isset($_SESSION['logged_in']) && $_SESSION['logged_in'] === true;
}

function requireLogin() {
    if(!isLoggedIn()) {
        header("Location: /public/index.php?page=login");
        exit();
    }
}

function getUserData() {
    if(isLoggedIn()) {
        return array(
            'id' => $_SESSION['user_id'],
            'nombre' => $_SESSION['user_nombre'],
            'email' => $_SESSION['user_email']
        );
    }
    return null;
}
?>