<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Recuperacao de Senha</title>
    <style type="text/css">
        * {
            margin: 0;
            padding: 0;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #2c3e50;
            background-color: #f4f4f4;
        }
        .wrapper {
            background-color: #f4f4f4;
            padding: 40px 0;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background-color: #ffffff;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.12);
        }
        .header {
            background: linear-gradient(135deg, #1a3a52 0%, #2c5282 100%);
            padding: 50px 20px;
            text-align: center;
            color: #000000;
        }
        .header h1 {
            margin: 0;
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }
        .header p {
            margin: 8px 0 0 0;
            font-size: 14px;
            opacity: 0.95;
            font-weight: 300;
        }
        .content {
            padding: 40px 30px;
        }
        .greeting {
            font-size: 18px;
            font-weight: 600;
            color: #1a3a52;
            margin-bottom: 20px;
        }
        .content p {
            margin: 0 0 16px 0;
            font-size: 15px;
            line-height: 1.7;
            color: #2c3e50;
        }
        .content p.info {
            color: #7f8c8d;
            font-size: 14px;
        }
        .content p strong {
            color: #1a3a52;
            font-weight: 600;
        }
        .button-wrapper {
            text-align: center;
            margin: 35px 0;
        }
        .button {
            display: inline-block;
            background: linear-gradient(135deg, #e74c3c 0%, #c0392b 100%);
            color: #000000;
            padding: 16px 45px;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(231, 76, 60, 0.3);
        }
        .button:hover {
            background: linear-gradient(135deg, #c0392b 0%, #a93226 100%);
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(231, 76, 60, 0.4);
        }
        .link-wrapper {
            background-color: #ecf0f1;
            border-left: 4px solid #e74c3c;
            padding: 14px 15px;
            margin: 20px 0;
            border-radius: 4px;
            word-break: break-all;
            font-size: 12px;
            color: #34495e;
            font-family: 'Courier New', monospace;
        }
        .link-label {
            font-size: 13px;
            font-weight: 600;
            color: #1a3a52;
            margin-bottom: 8px;
            display: block;
        }
        .warning {
            background-color: #fff8e1;
            border-left: 4px solid #f39c12;
            color: #7d6608;
            padding: 18px;
            border-radius: 6px;
            margin: 30px 0;
        }
        .warning strong {
            display: block;
            margin-bottom: 12px;
            font-size: 16px;
            color: #1a3a52;
            font-weight: 600;
        }
        .warning ul {
            margin: 0;
            padding-left: 20px;
        }
        .warning li {
            margin: 8px 0;
            font-size: 14px;
            color: #34495e;
            line-height: 1.6;
        }
        .divider {
            border-top: 2px solid #ecf0f1;
            margin: 35px 0;
        }
        .signature-section {
            color: #1a3a52;
            margin-bottom: 20px;
        }
        .signature-section p {
            margin: 5px 0;
        }
        .signature-name {
            font-weight: 600;
            color: #1a3a52;
        }
        .footer {
            background-color: #f8f9fa;
            padding: 30px 30px;
            text-align: center;
            font-size: 12px;
            color: #7f8c8d;
            border-top: 1px solid #ecf0f1;
        }
        .footer p {
            margin: 6px 0;
        }
        .footer-highlight {
            font-weight: 600;
            color: #34495e;
        }
        .copyright {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #ecf0f1;
            color: #95a5a6;
            font-size: 11px;
        }
    </style>
</head>
<body>
    <div class="wrapper">
        <div class="container">
            <div class="header">
                <h1>Recuperacao de Senha</h1>
                <p>Sistema de Gerenciamento de Baterias</p>
            </div>

            <div class="content">
                <p class="greeting">Ola,</p>

                <p>Voce solicitou uma recuperacao de senha para sua conta no sistema.</p>

                <p>Para redefinir sua senha, clique no botao abaixo:</p>

                <div class="button-wrapper">
                    <a href="<?php echo $resetUrl; ?>" class="button">Redefinir Senha</a>
                </div>

                <p><strong>Ou copie e cole este link no navegador:</strong></p>
                <div class="link-wrapper">
                    <span class="link-label">Link de Recuperacao:</span>
                    <?php echo $resetUrl; ?>

                </div>

                <div class="warning">
                    <strong>Atencao - Informacoes Importantes:</strong>
                    <ul>
                        <li>Este link e valido por <strong>1 hora</strong> a partir da solicitacao.</li>
                        <li>Se voce nao solicitou essa recuperacao, <strong>ignore este e-mail</strong> com seguranca.</li>
                        <li><strong>Nunca</strong> compartilhe este link com outras pessoas.</li>
                        <li>Guarde seu link em seguranca ate completar o processo.</li>
                    </ul>
                </div>

                <p class="info">Se tiver duvidas ou problemas ao redefinir sua senha, entre em contato conosco atraves do endereco de suporte.</p>

                <div class="divider"></div>

                <div class="signature-section">
                    <p>Atenciosamente,</p>
                    <p><span class="signature-name">Equipe de Suporte</span><br>Sistema de Gerenciamento de Baterias</p>
                </div>
            </div>

            <div class="footer">
                <p><span class="footer-highlight">Aviso de Privacidade:</span> Este e um e-mail automatico. Por favor, <strong>nao responda</strong> diretamente a este e-mail.</p>
                <p>Se nao solicitou essa recuperacao, delete este e-mail e sua conta permanecera segura.</p>
                <p class="copyright">
                    &copy; <?php echo e(date('Y')); ?> - Sistema de Gerenciamento de Baterias. Todos os direitos reservados.
                </p>
            </div>
        </div>
    </div>
</body>
</html>
<?php /**PATH C:\dev\ReactJS\sistems_vendas\api-saas\resources\views/emails/recuperar-senha.blade.php ENDPATH**/ ?>