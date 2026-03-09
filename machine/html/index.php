<?php
$user_flag = "unai{flag_usu4r10_l0c4l}";

// 1. Vulnerabilidad SSRF
if (isset($_GET['url'])) {
    $url = $_GET['url'];
    // file_get_contents actuará como un proxy vulnerable
    $content = @file_get_contents($url);
    if ($content === FALSE) {
        echo "Error: No se pudo conectar a " . htmlspecialchars($url);
    } else {
        echo $content;
    }
    exit;
}

// 2. Comprobación de acceso local para la Flag de Usuario
$is_local = false;
$client_ip = $_SERVER['REMOTE_ADDR'];
$forwarded_ip = isset($_SERVER['HTTP_X_FORWARDED_FOR']) ? $_SERVER['HTTP_X_FORWARDED_FOR'] : '';

if ($client_ip === '127.0.0.1' || strpos($forwarded_ip, '127.0.0.1') !== false) {
    $is_local = true;
}

// Renderizamos la vista
include('templates/flag.html');
?>