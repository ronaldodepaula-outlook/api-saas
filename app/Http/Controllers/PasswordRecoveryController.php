<?php

namespace App\Http\Controllers;

use App\Models\RecuperacaoSenha;
use App\Models\Usuario;         // usuários das EMPRESAS (ajuste se o nome do Model for outro)
use App\Models\SysUsuario;      // exemplo para SYS (ajuste para o seu model real)
use App\Mail\RecuperarSenhaMail;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Log;
use Carbon\Carbon;

class PasswordRecoveryController extends Controller
{
    /**
     * 1) Solicitar recuperação de senha
     * POST /api/auth/recuperar-senha/solicitar
     *
     * Body:
     * {
     *   "email": "user@empresa.com",
     *   "tipo_usuario": "EMPRESA" // ou "SYS"
     * }
     */
    public function solicitar(Request $request)
    {
        $data = $request->validate([
            'email'        => 'required|email',
            'tipo_usuario' => 'required|in:SYS,EMPRESA',
        ]);

        $email = $data['email'];
        $tipo  = $data['tipo_usuario'];

        // Descobre o usuário conforme o tipo
        $usuario = null;

        if ($tipo === 'EMPRESA') {
            $usuario = Usuario::where('email', $email)->first();
        } else {
            // SYS
            $usuario = SysUsuario::where('email', $email)->first();
        }

        // Para não expor se o e-mail existe ou não,
        // retornamos SEMPRE mensagem de sucesso
        if (!$usuario) {
            return response()->json([
                'message' => 'Se o e-mail estiver cadastrado, você receberá um link para redefinir a senha.'
            ]);
        }

        // Gera token
        $token = Str::random(64);

        // Opcional: invalidar tokens antigos deste usuário
        RecuperacaoSenha::where('tipo_usuario', $tipo)
            ->where('id_usuario', $usuario->getKey())
            ->update([
                'usado' => 1,
            ]);

        // Cria registro de recuperação
        RecuperacaoSenha::create([
            'tipo_usuario' => $tipo,
            'id_usuario'   => $usuario->getKey(),
            'email'        => $usuario->email,
            'token'        => $token,
            'expira_em'    => Carbon::now()->addHours(1),
            'usado'        => 0,
        ]);

        // Enviar e-mail com link de reset
        // Use o FRONTEND_URL se configurado, senão use APP_URL, senão use config
        $frontend = env('FRONTEND_URL');
        if (!$frontend) {
            $frontend = env('APP_URL', config('app.url'));
        }
        $frontend = rtrim($frontend, '/');
        
        // Construir URL de reset sem double encoding
        $resetUrl = $frontend . '/recuperar-senha?token=' . $token . '&tipo=' . $tipo;

        $html = view('emails.recuperar-senha', [
            'token' => $token,
            'tipo' => $tipo,
            'email' => $usuario->email,
            'resetUrl' => $resetUrl,
        ])->render();

        $sent = false;
        $sendMethod = null;

        // PRIMEIRO: Tenta PHPMailer (robusto e direto ao SMTP)
        if (class_exists('PHPMailer\\PHPMailer\\PHPMailer')) {
            Log::info('[PasswordRecovery] PHPMailer disponível, tentando enviar email', [
                'email' => $usuario->email,
                'tipo' => $tipo,
                'host' => env('MAIL_HOST'),
                'port' => env('MAIL_PORT'),
                'encryption' => env('MAIL_ENCRYPTION'),
            ]);

            try {
                $mail = new \PHPMailer\PHPMailer\PHPMailer(true);
                $mail->isSMTP();
                $mail->Host = env('MAIL_HOST');
                $mail->SMTPAuth = true;
                $mail->Username = env('MAIL_USERNAME');
                $mail->Password = env('MAIL_PASSWORD');
                $mail->Port = intval(env('MAIL_PORT', 587));
                // Desabilitar debug output completamente
                $mail->SMTPDebug = 0;

                // Configurar encriptação
                $encryption = strtolower(env('MAIL_ENCRYPTION', 'tls'));
                if ($encryption === 'ssl') {
                    $mail->SMTPSecure = 'ssl';
                } elseif ($encryption === 'tls') {
                    $mail->SMTPSecure = 'tls';
                } else {
                    $mail->SMTPSecure = false;
                }

                // Validar certificados (importante para SSL/TLS)
                $mail->SMTPOptions = [
                    'ssl' => [
                        'verify_peer'       => false,
                        'verify_peer_name'  => false,
                        'allow_self_signed' => true,
                    ]
                ];

                $fromAddress = env('MAIL_FROM_ADDRESS', 'noreply@' . parse_url(config('app.url'), PHP_URL_HOST));
                $fromName = env('MAIL_FROM_NAME', config('app.name'));

                $mail->setFrom($fromAddress, $fromName);
                $mail->addAddress($usuario->email);
                $mail->Subject = 'Recuperação de Senha - Sistema de Baterias';
                $mail->isHTML(true);
                $mail->CharSet = 'UTF-8';
                $mail->Encoding = '8bit';
                $mail->Body = $html;
                
                // Plain text version para fallback
                $plainText = <<<EOT
Recuperacao de Senha

Ola,

Voce solicitou uma recuperacao de senha para sua conta no sistema.

Para redefinir sua senha, clique no link abaixo:

$resetUrl

IMPORTANTE:
- Este link e valido por 1 hora a partir da solicitacao.
- Se voce nao solicitou essa recuperacao, ignore este e-mail com seguranca.
- Nunca compartilhe este link com outras pessoas.
- Guarde seu link em seguranca ate completar o processo.

Se tiver duvidas ou problemas ao redefinir sua senha, entre em contato conosco atraves do endereco de suporte.

Atenciosamente,
Equipe de Suporte
Sistema de Gerenciamento de Baterias

---
Aviso de Privacidade: Este e um e-mail automatico. Por favor, nao responda diretamente a este e-mail.
Se nao solicitou essa recuperacao, delete este e-mail e sua conta permanecera segura.

© 2025 - Sistema de Gerenciamento de Baterias. Todos os direitos reservados.
EOT;

                $mail->AltBody = $plainText;
                // O PHPMailer respeita o Encoding='8bit' e CharSet='UTF-8' automaticamente
                // Não precisamos adicionar header customizado (causa duplicação)

                $mail->send();
                $sent = true;
                $sendMethod = 'PHPMailer';
                Log::info('[PasswordRecovery] Email enviado com sucesso via PHPMailer', [
                    'email' => $usuario->email,
                    'tipo' => $tipo,
                    'from' => $fromAddress,
                ]);
            } catch (\Throwable $e) {
                Log::error('[PasswordRecovery] PHPMailer falhou ao enviar email', [
                    'email' => $usuario->email,
                    'tipo' => $tipo,
                    'error' => $e->getMessage(),
                    'code' => $e->getCode(),
                    'file' => $e->getFile() . ':' . $e->getLine(),
                ]);
            }
        } else {
            Log::warning('[PasswordRecovery] PHPMailer classe não encontrada', [
                'email' => $usuario->email,
            ]);
        }

        // FALLBACK: Se PHPMailer falhou, tenta Laravel Mail
        if (!$sent) {
            Log::info('[PasswordRecovery] Tentando fallback com Laravel Mail', [
                'email' => $usuario->email,
                'mailer' => config('mail.default'),
            ]);

            try {
                Mail::to($usuario->email)->send(new RecuperarSenhaMail($token, $tipo, $usuario->email));
                $sent = true;
                $sendMethod = 'Laravel Mail';
                Log::info('[PasswordRecovery] Email enviado com sucesso via Laravel Mail (fallback)', [
                    'email' => $usuario->email,
                    'tipo' => $tipo,
                ]);
            } catch (\Exception $e) {
                Log::error('[PasswordRecovery] Laravel Mail fallback também falhou', [
                    'email' => $usuario->email,
                    'tipo' => $tipo,
                    'error' => $e->getMessage(),
                    'code' => $e->getCode(),
                ]);
            }
        }

        // Log final
        if ($sent) {
            Log::info('[PasswordRecovery] Recuperação de senha solicitada com sucesso', [
                'email' => $usuario->email,
                'tipo' => $tipo,
                'token' => $token,
                'method' => $sendMethod,
            ]);
        } else {
            Log::critical('[PasswordRecovery] FALHA: Email não foi enviado por nenhum método', [
                'email' => $usuario->email,
                'tipo' => $tipo,
                'token' => $token,
            ]);
        }

        return response()->json([
            'message' => 'Se o e-mail estiver cadastrado, você receberá um link para redefinir a senha.'
        ]);
    }

    /**
     * Teste de conexão SMTP e envio de email
     * GET /api/auth/test-mail
     * Query params:
     *   - email: para qual email enviar o teste (default: MAIL_FROM_ADDRESS)
     */
    public function testMail(Request $request)
    {
        $testEmail = $request->query('email', env('MAIL_FROM_ADDRESS'));
        $results = [
            'timestamp' => now()->toIso8601String(),
            'config' => [
                'mailer' => config('mail.default'),
                'host' => env('MAIL_HOST'),
                'port' => env('MAIL_PORT'),
                'encryption' => env('MAIL_ENCRYPTION'),
                'from' => env('MAIL_FROM_ADDRESS'),
                'from_name' => env('MAIL_FROM_NAME'),
            ],
            'phpmailer' => [
                'available' => class_exists('PHPMailer\\PHPMailer\\PHPMailer'),
                'result' => null,
                'error' => null,
            ],
            'laravel_mail' => [
                'available' => true,
                'result' => null,
                'error' => null,
            ],
        ];

        // Teste PHPMailer
        if ($results['phpmailer']['available']) {
            try {
                $mail = new \PHPMailer\PHPMailer\PHPMailer(true);
                $mail->isSMTP();
                $mail->Host = env('MAIL_HOST');
                $mail->SMTPAuth = true;
                $mail->Username = env('MAIL_USERNAME');
                $mail->Password = env('MAIL_PASSWORD');
                $mail->Port = intval(env('MAIL_PORT', 587));
                
                $encryption = strtolower(env('MAIL_ENCRYPTION', 'tls'));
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

                $mail->setFrom(env('MAIL_FROM_ADDRESS'), env('MAIL_FROM_NAME'));
                $mail->addAddress($testEmail);
                $mail->Subject = '[TEST] Recuperação de Senha - Teste de Conexão';
                $mail->isHTML(true);
                $mail->Body = '<p>Este é um email de teste para validar a configuração de SMTP.</p><p>Hora: ' . now()->format('d/m/Y H:i:s') . '</p>';

                $mail->send();
                $results['phpmailer']['result'] = 'Email enviado com sucesso';
                Log::info('[TestMail] PHPMailer test email enviado', ['to' => $testEmail]);
            } catch (\Throwable $e) {
                $results['phpmailer']['error'] = $e->getMessage();
                Log::error('[TestMail] PHPMailer teste falhou', [
                    'error' => $e->getMessage(),
                    'to' => $testEmail,
                ]);
            }
        }

        // Teste Laravel Mail
        try {
            Mail::raw('Este é um email de teste da configuração Laravel Mail.', function ($message) use ($testEmail) {
                $message
                    ->to($testEmail)
                    ->subject('[TEST] Recuperação de Senha - Teste Laravel Mail');
            });
            $results['laravel_mail']['result'] = 'Email enviado com sucesso';
            Log::info('[TestMail] Laravel Mail test email enviado', ['to' => $testEmail]);
        } catch (\Exception $e) {
            $results['laravel_mail']['error'] = $e->getMessage();
            Log::error('[TestMail] Laravel Mail teste falhou', [
                'error' => $e->getMessage(),
                'to' => $testEmail,
            ]);
        }

        return response()->json($results);
    }

    /**
     * 2) Validar token de recuperação de senha
     * POST /api/auth/recuperar-senha/validar-token
     *
     * Body:
     * {
     *   "token": "abc123",
     *   "tipo_usuario": "EMPRESA"
     * }
     */
    public function validarToken(Request $request)
    {
        $data = $request->validate([
            'token'        => 'required|string',
            'tipo_usuario' => 'required|in:SYS,EMPRESA',
        ]);

        $rec = RecuperacaoSenha::where('token', $data['token'])
            ->where('tipo_usuario', $data['tipo_usuario'])
            ->where('usado', 0)
            ->where('expira_em', '>=', Carbon::now())
            ->first();

        if (!$rec) {
            return response()->json([
                'valid'  => false,
                'reason' => 'Token inválido ou expirado.',
            ], 400);
        }

        return response()->json([
            'valid'       => true,
            'email'       => $rec->email,
            'tipo_usuario'=> $rec->tipo_usuario,
        ]);
    }

    /**
     * 3) Resetar senha usando token
     * POST /api/auth/recuperar-senha/resetar
     *
     * Body:
     * {
     *   "token": "abc123",
     *   "tipo_usuario": "EMPRESA",
     *   "nova_senha": "123456",
     *   "nova_senha_confirmation": "123456"
     * }
     */
    public function resetarSenha(Request $request)
    {
        $data = $request->validate([
            'token'        => 'required|string',
            'tipo_usuario' => 'required|in:SYS,EMPRESA',
            'nova_senha'   => 'required|string|min:6|confirmed',
        ]);

        $rec = RecuperacaoSenha::where('token', $data['token'])
            ->where('tipo_usuario', $data['tipo_usuario'])
            ->where('usado', 0)
            ->where('expira_em', '>=', Carbon::now())
            ->first();

        if (!$rec) {
            return response()->json([
                'message' => 'Token inválido ou expirado.'
            ], 400);
        }

        // Descobre o usuário
        if ($rec->tipo_usuario === 'EMPRESA') {
            $usuario = Usuario::find($rec->id_usuario);
        } else {
            $usuario = SysUsuario::find($rec->id_usuario);
        }

        if (!$usuario) {
            return response()->json([
                'message' => 'Usuário não encontrado.'
            ], 404);
        }

        // Atualiza senha
        $usuario->senha = Hash::make($data['nova_senha']);
        $usuario->save();

        // Marca token como usado
        $rec->usado = 1;
        $rec->save();

        return response()->json([
            'message' => 'Senha alterada com sucesso.'
        ]);
    }
}
