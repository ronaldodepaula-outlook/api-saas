# Postman Collections — Guia de Uso

Este projeto já inclui collections Postman com todos os endpoints e exemplos de payloads. As collections estão em `colections/`:

- `SaaS Plataforma Completa — EMPRESA.postman_collection.json` — endpoints usados pelos usuários das empresas (clientes do SaaS).
- `SaaS Plataforma Completa — SYS.postman_collection.json` — endpoints para administração da plataforma (sys admin).
- `SaaS Plataforma Completa — BI.postman_collection.json` — endpoints de BI/analytics.

## Como importar

1. Abra o Postman.
2. Clique em `File > Import` e selecione um dos arquivos JSON em `colections/`.
3. Crie um Environment com as variáveis necessárias (exemplos abaixo).

## Variáveis de Environment recomendadas

- `base_url` — URL base da API (ex.: `http://localhost:8000/api`)
- `empresa_token` — token Bearer para autenticação das rotas da empresa
- `sys_token` — token Bearer para rotas SYS (admin)

## Estrutura geral das collections (resumo)

As collections agrupam endpoints por módulos. Principais módulos e endpoints:

1. Auth Empresa
   - `POST /auth/login` — autenticar usuário da empresa (retorna token)
   - `POST /auth/register-empresa` — registrar nova empresa + usuário
   - `POST /auth/usuarios` — criar usuário interno (owner/admin)
   - `POST /auth/recuperar-senha/solicitar` — solicita recuperação de senha
   - `POST /auth/recuperar-senha/validar-token` — valida token de recuperação
   - `POST /auth/recuperar-senha/resetar` — reset de senha

2. Clientes
   - `GET /clientes` — listar
   - `POST /clientes` — criar
   - `GET /clientes/{id}` — visualizar
   - `PUT /clientes/{id}` — atualizar

3. Baterias / Produto / Estoque
   - `GET /baterias` — listar produtos
   - `POST /baterias` — criar produto
   - `POST /estoque/movimentar` — entrada/saída de estoque
   - `GET /estoque/{id_bateria}/movimentacoes` — histórico

4. Atendimentos / Vendas
   - `POST /atendimentos` — criar atendimento (itens próximos à venda)
   - `GET /atendimentos` — listar atendimentos

5. Financeiro (empresa)
   - `GET /financeiro/contas/receber` — listar contas a receber
   - `POST /financeiro/contas/receber/{id}/receber` — marcar como recebido
   - Integrações de cobrança e pagamentos via `tb_cobrancas_saas` e `tb_pagamentos_saas`

6. SYS (admin)
   - Gestão de empresas, assinaturas, faturamento e dashboards da plataforma

7. BI
   - Endpoints analíticos para estoques e financeiro

## Regras de negócio e dicas de uso

- As rotas protegidas exigem header `Authorization: Bearer {{empresa_token}}` ou `{{sys_token}}` conforme o escopo.
- Muitas requests esperam JSON com nomes de campos exatos (veja exemplos em cada request da collection).
- Para testes locais, defina `base_url` como `http://localhost:8000/api`.

## Exportar/executar uma Collection (runner)

- No Postman, abra a collection e clique em `Run` para abrir o Collection Runner.
- Use um Environment com `base_url` e tokens configurados.
- Você pode usar arquivos CSV/JSON com dados de teste para executar múltiplos casos.

## Como atualizar as collections

- Após criar/alterar endpoints no código, abra o Postman e atualize/edite as requests.
- Exporte novamente a collection JSON para commit em `colections/`.

## Observações finais

As descrições dentro das requests na collection documentam validações, campos obrigatórios e exemplos — para entendimento completo, importe as collections e leia cada request.

Se quiser, eu posso:
- Gerar um `README` automático com resumo de todos endpoints extraídos das collections.
- Criar um script que converte a collection em documentação Markdown (usando `postman-to-markdown` ou `widdershins`).

Diga qual das opções prefere e eu gero o artefato.