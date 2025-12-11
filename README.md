# Sistema de Gerenciamento de Baterias — API (SaaS)

API backend do sistema SaaS para varejo: vendas, controle de estoque, garantias, clientes e financeiro.

<p align="center">
	<a href="https://rdpsolutions.online"><strong>rdpsolutions.online</strong></a>
</p>

## Visão rápida

- Linguagem: PHP 8.1
- Framework: Laravel 10
- Banco: MySQL
- Envios de e-mail: PHPMailer (SMTP)

Esta API foi construída para suportar múltiplas empresas (multi-tenant), com módulos de estoque, vendas/atendimento, financeiro e BI.

## O que tem neste repositório

- Código da API (Laravel) — endpoints em `routes/api.php`
- Migrations para o banco de dados em `database/migrations`
- Collections Postman com todos os endpoints: `colections/` (EMPRESA, SYS, BI)
- Documentação técnica em `docs/`

## Links importantes

- Documentação técnica completa: `docs/PROJECT_README.md`
- Documentação da API: `docs/API_DOCUMENTATION.md`
- Fluxos e runbook: `docs/user-flows.md`, `docs/operational-flow.md`
- Collections Postman: `colections/*.postman_collection.json`

## Como usar as Postman Collections (rápido)

1. Abra o Postman (ou Insomnia).
2. Importe o arquivo JSON em `colections/SaaS Plataforma Completa — EMPRESA.postman_collection.json` (ou `SYS` / `BI`).
3. Crie um ambiente (Environment) no Postman com as variáveis:
	 - `base_url` — ex.: `http://localhost:8000/api` ou `https://api.rdpsolutions.online/api`
	 - `empresa_token` — token JWT/Bearer obtido no login
	 - `sys_token` — token do admin SYSTEM (se aplicável)
4. Use a coleção e execute as requests. Cada request contém descrição e corpo de exemplo.

## Regras de negócio (resumo das collections)

- Autenticação empresa: endpoints `POST /auth/login`, `POST /auth/register-empresa`, `POST /auth/usuarios` (criar usuários internos). Token via header `Authorization: Bearer <token>`.
- Recuperação de senha: `POST /auth/recuperar-senha/solicitar` -> envia e-mail com link contendo `token` e `tipo`.
- Estoque / Produtos: `GET /baterias`, `POST /estoque/movimentar`, histórico por bateria.
- Atendimentos / Vendas: `POST /atendimentos` (cria atendimento com itens), finalização com `finalizadoras` pode gerar contas a receber.
- Financeiro: geração de cobranças SaaS (`tb_cobrancas_saas`), pagamentos (`tb_pagamentos_saas`), fluxo de caixa.

Para regras detalhadas, importe a collection e leia as descrições de cada request — elas documentam validações e requisitos de payload.

## Instalação (desenvolvimento)

1. Clone o repositório

```powershell
git clone <repo-url> api-saas
cd api-saas
```

2. Dependências e env

```powershell
composer install
cp .env.example .env
php artisan key:generate
```

Edite `.env` com `DB_*` e `MAIL_*`.

3. Migrations

```powershell
php artisan migrate
php artisan db:seed
```

4. Rodar local

```powershell
php artisan serve --host=0.0.0.0 --port=8000
```

## Como documentar / publicar no GitHub (apresentação)

- Este `README.md` é o conteúdo principal que aparecerá na página do repositório.
- Para a documentação mais detalhada (fluxos, ERD, runbook) use os arquivos em `docs/`.
- Importe as collections no Postman e exporte um `Run` ou `Environment` para compartilhar com QA ou stakeholders.

## Próximos passos recomendados

1. Gerar ERD visual (`docs/assets/erd-diagram.svg`) usando MySQL Workbench ou `beyondcode/laravel-er-diagram-generator`.
2. Criar arquivos `.docx` ou Google Docs a partir do Markdown (`docs/*.md`) para apresentação.
3. Configurar SPF/DKIM para `rdpsolutions.online` (melhora entrega de e-mails).

---

Se quiser, eu atualizo a README com screenshots/GIFs (forneça imagens em `docs/assets`), gero o ERD automático e publico um `.docx` pronto para upload no Google Drive.

---

© 2025 — Sistema de Gerenciamento de Baterias

