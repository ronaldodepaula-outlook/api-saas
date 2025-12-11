# Projeto: Sistema de Gerenciamento de Baterias — API (Documentação Padrão)

## Descrição clara

API backend do Sistema de Gerenciamento de Baterias — plataforma SaaS para lojas e oficinas que gerenciam estoque, atendimentos, vendas e finanças.

## Tecnologias utilizadas

- PHP 8.1
- Laravel 10
- MySQL
- PHPMailer (envio de e-mails SMTP)
- Composer

## Arquitetura

- API RESTful em Laravel
- Multi-tenant por `tb_empresas` (cada empresa isolada por `id_empresa`)
- Autenticação por token via middleware (`empresa.auth`, `sys.auth`)
- Módulos separados: Estoque, Atendimento, Financeiro, BI

## Como instalar (resumo)

1. Clonar repositório
2. `composer install`
3. Copiar `.env` e ajustar variáveis
4. `php artisan migrate --seed`
5. `php artisan serve`

## Como rodar (ambiente local)

- Rodar servidor: `php artisan serve --host=0.0.0.0 --port=8000`
- Executar jobs: `php artisan queue:work` (quando necessário)

## Testes de API (exemplo)

- Recuperação de senha (POST)
```
POST /api/auth/recuperar-senha/solicitar
{ "email": "user@empresa.com", "tipo_usuario": "EMPRESA" }
```

## Prints / GIF

Coloque imagens em `docs/assets` e referencie aqui.

## Melhorias futuras

- Implementar SPF/DKIM para melhorar entrega de e-mails
- Adicionar testes automatizados (PHPUnit)

## Diferenciais do projeto

- Estrutura modular pronta para multi-tenant
- Painéis BI embutidos para estoque e financeiro

---

Consulte `docs/API_DOCUMENTATION.md` e `docs/db-schema.md` para documentação técnica detalhada.