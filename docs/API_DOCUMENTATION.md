# API Documentation — Sistema de Gerenciamento de Baterias (API)

## Visão Geral

Esta documentação descreve os endpoints principais da API, autenticação e exemplos de uso.

Base URL (exemplo): `https://api.example.com` ou em dev `http://localhost:8000`

---

## Endpoints públicos

### 1) Solicitar recuperação de senha
- URL: `POST /api/auth/recuperar-senha/solicitar`
- Body (JSON):
  - `email` (string) — e-mail do usuário
  - `tipo_usuario` (string) — `EMPRESA` ou `SYS`
- Resposta:
  - `200 OK` — { "message": "Se o e-mail estiver cadastrado, você receberá um link para redefinir a senha." }

Exemplo curl:

```bash
curl -X POST https://your-api.example.com/api/auth/recuperar-senha/solicitar \
  -H 'Content-Type: application/json' \
  -d '{"email":"user@empresa.com","tipo_usuario":"EMPRESA"}'
```

### 2) Validar token de recuperação
- URL: `POST /api/auth/recuperar-senha/validar-token`
- Body: `{ "token": "<token>" }
`

### 3) Resetar senha
- URL: `POST /api/auth/recuperar-senha/resetar`
- Body: `{ "token":"<token>", "password":"novaSenha" }`

---

## Autenticação (rotas protegidas - empresa)

- Login: `POST /api/auth/login` — retorna token JWT ou token customizado
- Autenticar nas rotas protegidas adicionando header `Authorization: Bearer <token>`

Exemplo (curl):

```bash
curl -H "Authorization: Bearer <token>" https://your-api.example.com/clientes
```

---

## Rotas principais (resumo)

- SYS (admin da plataforma): prefix `/api/sys/*` (requer `sys.auth`)
- Empresa (usuário cliente): rotas com middleware `empresa.auth`
  - `GET /api/clientes` — listar clientes
  - `POST /api/clientes` — criar cliente
  - `GET /api/baterias` — listar baterias
  - `POST /api/estoque/movimentar` — movimentar estoque
  - `GET /api/bi/dashboard` — BI

(Consulte `routes/api.php` para lista completa de rotas e permissões)

---

## Boas práticas

- Use `Accept: application/json` e `Content-Type: application/json` nos requests.
- Valide sempre erros HTTP 4xx para mostrar mensagens amigáveis no frontend.

---

## Erros comuns

- 401 Unauthorized — token inválido/expirado
- 422 Unprocessable Entity — validação de campos
- 500 Internal Server Error — ver logs no servidor

---

## Integração de frontend

- Use `FRONTEND_URL` no `.env` para construir links de recuperação e redirecionamentos.
- Para o envio de e-mails use o endpoint de recuperação; o email conterá `resetUrl` com token.

---

## Contato/Support

- Suporte técnico: `suporte@rdpsolutions.online`