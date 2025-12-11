<?php
/**
 * Script de limpeza de cache - Acesse via:
 * https://rdpsolutions.online/api-saas/public/clear-cache.php?token=sua_chave_secreta
 * 
 * IMPORTANTE: Configure uma chave secreta forte no .env ou altere abaixo
 */

// Chave de segurança (altere para uma chave forte)
$tokenEsperado = getenv('CACHE_CLEAR_TOKEN') ?? 'chave_secreta_forte_aqui';
$tokenRecebido = $_GET['token'] ?? '';

if ($tokenRecebido !== $tokenEsperado) {
    http_response_code(403);
    die(json_encode([
        'success' => false,
        'message' => 'Token inválido ou não fornecido'
    ]));
}

// Caminho base do Laravel
$basePath = __DIR__ . '/../';
$bootstrapCachePath = $basePath . 'bootstrap/cache/';

// Array de caches a limpar
$cachesParaLimpar = [
    'routes-v7.php',
    'routes.php',
    'config.php',
    'services.php',
    'packages.php',
];

$resultados = [];

// Limpar arquivos de cache
foreach ($cachesParaLimpar as $cache) {
    $caminhoCache = $bootstrapCachePath . $cache;
    if (file_exists($caminhoCache)) {
        if (unlink($caminhoCache)) {
            $resultados[$cache] = ['status' => 'deletado', 'caminho' => $caminhoCache];
        } else {
            $resultados[$cache] = ['status' => 'erro ao deletar', 'caminho' => $caminhoCache];
        }
    } else {
        $resultados[$cache] = ['status' => 'arquivo não encontrado', 'caminho' => $caminhoCache];
    }
}

// Executar artisan commands se possível
$artisanPath = $basePath . 'artisan';
if (file_exists($artisanPath)) {
    $comandos = [
        'route:clear',
        'config:clear',
        'cache:clear',
        'view:clear',
    ];
    
    foreach ($comandos as $comando) {
        $output = shell_exec("php {$artisanPath} {$comando} 2>&1");
        $resultados[$comando] = [
            'status' => 'executado',
            'output' => trim($output)
        ];
    }
    
    // Executar composer dump-autoload
    $output = shell_exec("cd {$basePath} && composer dump-autoload 2>&1");
    $resultados['composer dump-autoload'] = [
        'status' => 'executado',
        'output' => trim($output)
    ];
}

// Verificar se há erros na pasta storage/logs
$logFile = $basePath . 'storage/logs/laravel.log';
$recentErrors = [];
if (file_exists($logFile)) {
    $lines = file($logFile, FILE_SKIP_EMPTY_LINES);
    $recentErrors = array_slice($lines, -20); // Últimas 20 linhas
}

// Retornar resultado
header('Content-Type: application/json');
echo json_encode([
    'success' => true,
    'message' => 'Limpeza de caches executada com sucesso',
    'resultados' => $resultados,
    'recent_log_lines' => count($recentErrors) > 0 ? $recentErrors : 'Nenhum erro recente',
    'timestamp' => date('Y-m-d H:i:s'),
], JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES);
