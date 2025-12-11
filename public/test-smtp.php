<?php
/**
 * Test SMTP Connection Helper
 * Arquivo para testar conectividade SMTP e enviar emails de teste
 * 
 * Uso: 
 * 1. Coloque este arquivo em public/ do seu servidor
 * 2. Acesse: https://seu-dominio.com/test-smtp.php?secret=SEU_TOKEN
 * 3. Após teste, remova este arquivo do servidor
 */

// Validar token de segurança
$secret = getenv('FLUSH_SECRET') ?: getenv('APP_KEY') ?: 'default-test-key';
$providedSecret = $_GET['secret'] ?? null;

if (!$providedSecret || $providedSecret !== $secret) {
    http_response_code(403);
    echo json_encode(['error' => 'Forbidden: invalid or missing secret token']);
    exit(1);
}

// Carregar configurações do .env
if (file_exists(__DIR__ . '/../.env')) {
    $env = parse_ini_file(__DIR__ . '/../.env');
} else {
    http_response_code(500);
    echo json_encode(['error' => '.env file not found']);
    exit(1);
}

$results = [
    'timestamp' => date('Y-m-d H:i:s'),
    'config' => [
        'host' => $env['MAIL_HOST'] ?? 'NOT SET',
        'port' => $env['MAIL_PORT'] ?? 'NOT SET',
        'encryption' => $env['MAIL_ENCRYPTION'] ?? 'NOT SET',
        'username' => isset($env['MAIL_USERNAME']) ? substr($env['MAIL_USERNAME'], 0, 5) . '***' : 'NOT SET',
        'from' => $env['MAIL_FROM_ADDRESS'] ?? 'NOT SET',
    ],
    'tests' => [],
];

// Teste 1: Verificar se fsockopen/stream_socket_create está disponível
$results['tests']['socket_support'] = [
    'fsockopen' => function_exists('fsockopen'),
    'stream_socket_create' => function_exists('stream_socket_create'),
];

// Teste 2: Conectividade de rede básica (ping ao host SMTP)
$host = $env['MAIL_HOST'] ?? null;
$port = $env['MAIL_PORT'] ?? 587;

if ($host) {
    $errno = 0;
    $errstr = '';
    $fp = @fsockopen($host, $port, $errno, $errstr, 5);
    
    if ($fp) {
        fclose($fp);
        $results['tests']['smtp_connection'] = [
            'status' => 'success',
            'message' => "Conectado ao {$host}:{$port}",
        ];
    } else {
        $results['tests']['smtp_connection'] = [
            'status' => 'failed',
            'error' => "Não conseguiu conectar: {$errstr} ({$errno})",
        ];
    }
}

// Teste 3: PHPMailer (se instalado)
if (file_exists(__DIR__ . '/../vendor/autoload.php')) {
    require_once __DIR__ . '/../vendor/autoload.php';
    
    if (class_exists('PHPMailer\\PHPMailer\\PHPMailer')) {
        $results['tests']['phpmailer_available'] = true;
        
        // Tentar enviar email de teste com PHPMailer
        $testEmail = $_GET['email'] ?? ($env['MAIL_FROM_ADDRESS'] ?? 'test@example.com');
        
        try {
            $mail = new PHPMailer\PHPMailer\PHPMailer(true);
            $mail->isSMTP();
            $mail->Host = $env['MAIL_HOST'];
            $mail->SMTPAuth = true;
            $mail->Username = $env['MAIL_USERNAME'];
            $mail->Password = $env['MAIL_PASSWORD'];
            $mail->Port = intval($env['MAIL_PORT'] ?? 587);
            
            $encryption = strtolower($env['MAIL_ENCRYPTION'] ?? 'tls');
            if ($encryption === 'ssl') {
                $mail->SMTPSecure = 'ssl';
            } elseif ($encryption === 'tls') {
                $mail->SMTPSecure = 'tls';
            }
            
            $mail->SMTPOptions = [
                'ssl' => [
                    'verify_peer'       => false,
                    'verify_peer_name'  => false,
                    'allow_self_signed' => true,
                ]
            ];
            
            $mail->setFrom($env['MAIL_FROM_ADDRESS'], $env['MAIL_FROM_NAME'] ?? 'Test');
            $mail->addAddress($testEmail);
            $mail->Subject = '[TEST] SMTP Configuration Test - ' . date('d/m/Y H:i:s');
            $mail->isHTML(true);
            $mail->Body = '<p>Este é um email de teste para validar a configuração SMTP do seu servidor.</p>';
            
            $mail->send();
            $results['tests']['phpmailer_send'] = [
                'status' => 'success',
                'message' => "Email de teste enviado para {$testEmail}",
            ];
        } catch (Exception $e) {
            $results['tests']['phpmailer_send'] = [
                'status' => 'failed',
                'error' => $e->getMessage(),
            ];
        }
    } else {
        $results['tests']['phpmailer_available'] = false;
        $results['tests']['phpmailer_available_error'] = 'PHPMailer class not found in vendor';
    }
}

// Saída
header('Content-Type: application/json');
echo json_encode($results, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES);
