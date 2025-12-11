# Database Schema (Resumo)

Este documento apresenta um resumo das principais tabelas e relacionamentos encontrados em `database/migrations`.

## Diagrama ER (Mermaid)

```mermaid
erDiagram
    TB_EMPRESAS {
        bigint id_empresa PK
        string razao_social
        string cnpj
    }
    TB_USUARIOS {
        bigint id_usuario PK
        bigint id_empresa FK
        string nome
        string email
    }
    TB_PLANOS {
        bigint id_plano PK
        string nome_plano
    }
    TB_ASSINATURAS_EMPRESA {
        bigint id_assinatura PK
        bigint id_empresa FK
        bigint id_plano FK
    }
    TB_COBRANCAS_SAAS {
        bigint id_cobranca PK
        bigint id_empresa FK
        bigint id_assinatura FK
    }
    TB_PAGAMENTOS_SAAS {
        bigint id_pagamento PK
        bigint id_cobranca FK
        bigint id_empresa FK
    }
    TB_BATERIAS {
        bigint id_bateria PK
        bigint id_empresa FK
        string codigo
        string modelo
    }
    TB_ESTOQUE {
        bigint id_estoque PK
        bigint id_empresa FK
        bigint id_bateria FK
        int quantidade_atual
    }

    TB_EMPRESAS ||--o{ TB_USUARIOS : contains
    TB_EMPRESAS ||--o{ TB_ASSINATURAS_EMPRESA : has
    TB_PLANOS ||--o{ TB_ASSINATURAS_EMPRESA : defines
    TB_ASSINATURAS_EMPRESA ||--o{ TB_COBRANCAS_SAAS : generates
    TB_COBRANCAS_SAAS ||--o{ TB_PAGAMENTOS_SAAS : paid_by
    TB_EMPRESAS ||--o{ TB_BATERIAS : has
    TB_BATERIAS ||--o{ TB_ESTOQUE : stocked_as
    TB_EMPRESAS ||--o{ TB_ESTOQUE : stock_for
```

## Tabelas e campos (resumo selecionado)

- `tb_empresas` — cadastro das empresas (tenant): `id_empresa`, `razao_social`, `cnpj`, `email_contato`, `status_conta`, `data_ativacao`, `data_cancelamento`.
- `tb_usuarios` — usuários da empresa: `id_usuario`, `id_empresa`, `nome`, `email`, `senha`, `perfil`.
- `tb_planos` — planos SaaS: `id_plano`, `nome_plano`, `valor_mensal`, `limite_usuarios`.
- `tb_assinaturas_empresa` — assinatura da empresa a um plano: `id_assinatura`, `id_empresa`, `id_plano`, `data_inicio`, `data_fim`, `status`.
- `tb_cobrancas_saas` — cobranças geradas por assinatura: `id_cobranca`, `id_empresa`, `id_assinatura`, `valor_cobranca`, `data_vencimento`, `status`.
- `tb_pagamentos_saas` — pagamentos das cobranças: `id_pagamento`, `id_cobranca`, `id_empresa`, `valor_pago`, `data_pagamento`, `meio_pagamento`.
- `tb_baterias` — produtos: `id_bateria`, `id_empresa`, `codigo`, `modelo`, `amperagem`, `preco_venda`, `id_categoria`.
- `tb_estoque` — registro de estoque por empresa e bateria: `id_estoque`, `id_empresa`, `id_bateria`, `quantidade_atual`.

## Observações

- Os nomes das tabelas usam prefixo `tb_`.
- Muitas tabelas usam `foreignId(...)->constrained(...)` nas migrations — consulte `database/migrations` para detalhes e constraints.

## Como gerar diagrama completo

Sugestão: usar `laravel-erd-generator` ou exportar o esquema para MySQL Workbench e gerar diagrama visual.

```bash
# Exemplo de pacote (opcional)
composer require beyondcode/laravel-er-diagram-generator --dev
php artisan generate:erd
```

Coloque o SVG/PNG do diagrama em `docs/assets`.