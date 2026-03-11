<?php
$user_flag = "unai{flag_usu4r10_l0c4l}";

// 1. Vulnerabilidad SSRF con WAF
if (isset($_GET['url'])) {
    $url = $_GET['url'];
    
    // WAF: Bloquea intentos obvios de escanear la red interna
    if (preg_match('/(10\.|127\.|192\.|172\.|localhost)/i', $url)) {
        die("<strong style='color:red;'>[WAF BLOCKED] Intento de acceso a IP interna detectado. Su IP ha sido registrada.</strong>");
    }

    $content = @file_get_contents($url);
    if ($content === FALSE) {
        echo "Error: Timeout o puerto cerrado en " . htmlspecialchars($url);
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