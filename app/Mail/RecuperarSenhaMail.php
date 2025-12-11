<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class RecuperarSenhaMail extends Mailable
{
    use Queueable, SerializesModels;

    public $token;
    public $tipo_usuario;
    public $email;

    /**
     * Create a new message instance.
     */
    public function __construct($token, $tipo_usuario, $email = null)
    {
        $this->token = $token;
        $this->tipo_usuario = $tipo_usuario;
        $this->email = $email;
    }

    /**
     * Get the message envelope.
     */
    public function envelope(): Envelope
    {
        return new Envelope(
            subject: 'Recuperação de Senha - Sistema de Baterias',
        );
    }

    /**
     * Get the message content definition.
     */
    public function content(): Content
    {
        // Determinar a URL base conforme o tipo de usuário
        $baseUrl = config('app.url', 'hhttps://rdpsolutions.online/api-saas/public');
        
        // Definir URL de reset conforme tipo de usuário
        if ($this->tipo_usuario === 'SYS') {
            $resetUrl = $baseUrl . '/resetar-senha-sys?token=' . $this->token;
        } else {
            $resetUrl = $baseUrl . '/resetar-senha?token=' . $this->token;
        }

        return new Content(
            view: 'emails.recuperar-senha',
            with: [
                'token' => $this->token,
                'tipo_usuario' => $this->tipo_usuario,
                'resetUrl' => $resetUrl,
            ],
        );
    }

    /**
     * Get the message headers for UTF-8 encoding.
     */
    public function headers()
    {
        return [
            'X-Mailer' => 'Laravel-SAAS',
            'Content-Type' => 'text/html; charset=UTF-8',
            'Content-Transfer-Encoding' => '8bit',
        ];
    }

    /**
     * Get the attachments for the message.
     *
     * @return array<int, \Illuminate\Mail\Mailables\Attachment>
     */
    public function attachments(): array
    {
        return [];
    }
}
