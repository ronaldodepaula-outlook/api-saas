<?php
/**
 * Script de debug - Verifica se a rota está registrada corretamente
 * Acesse via: https://rdpsolutions.online/api-saas/public/debug-routes.php?token=chave_secreta
 */

$tokenEsperado = getenv('CACHE_CLEAR_TOKEN') ?? 'chave_secreta_forte_aqui';
$tokenRecebido = $_GET['token'] ?? '';

if ($tokenRecebido !== $tokenEsperado) {
    http_response_code(403);
    die(json_encode(['success' => false, 'message' => 'Token inválido']));
}

// Carregar a aplicação Laravel
$basePath = __DIR__ . '/../';
require $basePath . 'vendor/autoload.php';
$app = require_once $basePath . 'bootstrap/app.php';

// Obter o router
$router = $app->make('router');

// Buscar rotas que contenham 'finalizadoras'
$rotas = [];
foreach ($router->getRoutes() as $route) {
    if (strpos($route->uri, 'finalizadoras') !== false) {
        $rotas[] = [
            'method' => $route->methods[0] ?? 'N/A',
            'uri' => $route->uri,
            'action' => $route->action['controller'] ?? 'N/A',
            'middleware' => $route->middleware(),
        ];
    }
}

header('Content-Type: application/json');
echo json_encode([
    'success' => true,
    'message' => 'Rotas encontradas para finalizadoras',
    'rotas' => $rotas,
    'total' => count($rotas),
    'timestamp' => date('Y-m-d H:i:s'),
], JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES);
