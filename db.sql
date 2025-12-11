-- =====================================================================
-- BANCO DE DADOS COMPLETO - SISTEMA SaaS DE ATENDIMENTO E BATERIAS
-- Backend: Laravel / MySQL
-- =====================================================================
-- Observação: ajuste o nome do banco antes de executar, se desejar
-- =====================================================================

-- CREATE DATABASE IF NOT EXISTS saas_baterias CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE saas_baterias;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- =====================================================================
-- MÓDULO SaaS - PLATAFORMA (ADMIN GERAL)
-- =====================================================================

CREATE TABLE TB_EMPRESAS (
    id_empresa           BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    razao_social         VARCHAR(200) NOT NULL,
    nome_fantasia        VARCHAR(200) NULL,
    cnpj                 VARCHAR(18)  NOT NULL,
    inscricao_estadual   VARCHAR(30)  NULL,
    telefone             VARCHAR(20)  NULL,
    email_contato        VARCHAR(150) NOT NULL,
    endereco             VARCHAR(255) NULL,
    cidade               VARCHAR(120) NULL,
    estado               CHAR(2)      NULL,
    cep                  VARCHAR(10)  NULL,
    status_conta         ENUM('trial','ativa','inadimplente','suspensa','cancelada') NOT NULL DEFAULT 'trial',
    data_ativacao        DATE NULL,
    data_cancelamento    DATE NULL,
    motivo_cancelamento  VARCHAR(255) NULL,
    ativo                TINYINT(1) NOT NULL DEFAULT 1,
    created_at           TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_tb_empresas_cnpj (cnpj),
    UNIQUE KEY uk_tb_empresas_email (email_contato)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_PLANOS (
    id_plano       BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome_plano     VARCHAR(100) NOT NULL,
    descricao      TEXT NULL,
    valor_mensal   DECIMAL(10,2) NOT NULL,
    limite_usuarios INT NULL,
    limite_lojas    INT NULL,
    ativo          TINYINT(1) NOT NULL DEFAULT 1,
    created_at     TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_SYS_USUARIOS (
    id_sys_usuario BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome           VARCHAR(150) NOT NULL,
    email          VARCHAR(150) NOT NULL,
    senha          VARCHAR(255) NOT NULL,
    perfil         ENUM('super_admin','financeiro','suporte') NOT NULL DEFAULT 'super_admin',
    ativo          TINYINT(1) NOT NULL DEFAULT 1,
    created_at     TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uk_tb_sys_usuarios_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_ASSINATURAS_EMPRESA (
    id_assinatura  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa     BIGINT UNSIGNED NOT NULL,
    id_plano       BIGINT UNSIGNED NOT NULL,
    data_inicio    DATE NOT NULL,
    data_fim       DATE NULL,
    tipo_cobranca  ENUM('mensal','anual') NOT NULL DEFAULT 'mensal',
    dia_cobranca   TINYINT UNSIGNED NOT NULL DEFAULT 1,
    status         ENUM('ativa','em_atraso','suspensa','cancelada') NOT NULL DEFAULT 'ativa',
    em_trial       TINYINT(1) NOT NULL DEFAULT 0,
    data_fim_trial DATE NULL,
    created_at     TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_assinatura_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_assinatura_plano   FOREIGN KEY (id_plano)   REFERENCES TB_PLANOS(id_plano)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_COBRANCAS_SAAS (
    id_cobranca    BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa     BIGINT UNSIGNED NOT NULL,
    id_assinatura  BIGINT UNSIGNED NOT NULL,
    periodo_inicio DATE NOT NULL,
    periodo_fim    DATE NOT NULL,
    valor_cobranca DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    status         ENUM('pendente','pago','cancelado','vencido') NOT NULL DEFAULT 'pendente',
    criado_em      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    atualizado_em  TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_cobranca_empresa    FOREIGN KEY (id_empresa)    REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_cobranca_assinatura FOREIGN KEY (id_assinatura) REFERENCES TB_ASSINATURAS_EMPRESA(id_assinatura)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_PAGAMENTOS_SAAS (
    id_pagamento    BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_cobranca     BIGINT UNSIGNED NOT NULL,
    id_empresa      BIGINT UNSIGNED NOT NULL,
    valor_pago      DECIMAL(10,2) NOT NULL,
    data_pagamento  DATETIME NOT NULL,
    meio_pagamento  ENUM('boleto','cartao_credito','pix','transferencia','outros') NOT NULL,
    codigo_transacao VARCHAR(150) NULL,
    observacao      VARCHAR(255) NULL,
    created_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pagamento_cobranca FOREIGN KEY (id_cobranca) REFERENCES TB_COBRANCAS_SAAS(id_cobranca),
    CONSTRAINT fk_pagamento_empresa  FOREIGN KEY (id_empresa)  REFERENCES TB_EMPRESAS(id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_HISTORICO_LICENCA (
    id_historico   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa     BIGINT UNSIGNED NOT NULL,
    id_assinatura  BIGINT UNSIGNED NOT NULL,
    status_anterior ENUM('trial','ativa','inadimplente','suspensa','cancelada') NULL,
    status_novo    ENUM('trial','ativa','inadimplente','suspensa','cancelada') NOT NULL,
    motivo         VARCHAR(255) NULL,
    alterado_por_sys_usuario BIGINT UNSIGNED NULL,
    data_alteracao TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_histlic_empresa    FOREIGN KEY (id_empresa)    REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_histlic_assinatura FOREIGN KEY (id_assinatura) REFERENCES TB_ASSINATURAS_EMPRESA(id_assinatura),
    CONSTRAINT fk_histlic_sysuser    FOREIGN KEY (alterado_por_sys_usuario) REFERENCES TB_SYS_USUARIOS(id_sys_usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- MÓDULO DE CATEGORIAS / GRUPOS / SUBGRUPOS (COMUM A PRODUTOS E FINANCEIRO)
-- =====================================================================

CREATE TABLE TB_CATEGORIAS (
    id_categoria BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa   BIGINT UNSIGNED NOT NULL,
    nome         VARCHAR(150) NOT NULL,
    descricao    VARCHAR(255) NULL,
    ativo        TINYINT(1) NOT NULL DEFAULT 1,
    created_at   TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_categorias_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_GRUPOS (
    id_grupo     BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa   BIGINT UNSIGNED NOT NULL,
    id_categoria BIGINT UNSIGNED NOT NULL,
    nome         VARCHAR(150) NOT NULL,
    descricao    VARCHAR(255) NULL,
    ativo        TINYINT(1) NOT NULL DEFAULT 1,
    created_at   TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_grupos_empresa   FOREIGN KEY (id_empresa)   REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_grupos_categoria FOREIGN KEY (id_categoria) REFERENCES TB_CATEGORIAS(id_categoria)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_SUBGRUPOS (
    id_subgrupo  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa   BIGINT UNSIGNED NOT NULL,
    id_categoria BIGINT UNSIGNED NOT NULL,
    id_grupo     BIGINT UNSIGNED NOT NULL,
    nome         VARCHAR(150) NOT NULL,
    descricao    VARCHAR(255) NULL,
    ativo        TINYINT(1) NOT NULL DEFAULT 1,
    created_at   TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_subgrupos_empresa   FOREIGN KEY (id_empresa)   REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_subgrupos_categoria FOREIGN KEY (id_categoria) REFERENCES TB_CATEGORIAS(id_categoria),
    CONSTRAINT fk_subgrupos_grupo     FOREIGN KEY (id_grupo)     REFERENCES TB_GRUPOS(id_grupo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- MÓDULO DE USUÁRIOS DAS EMPRESAS (AUTH CUSTOM)
-- =====================================================================

CREATE TABLE TB_USUARIOS (
    id_usuario BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa BIGINT UNSIGNED NOT NULL,
    nome       VARCHAR(120) NOT NULL,
    email      VARCHAR(150) NOT NULL,
    senha      VARCHAR(255) NOT NULL,
    telefone   VARCHAR(20) NULL,
    perfil     ENUM('owner','admin','vendedor','tecnico') NOT NULL DEFAULT 'vendedor',
    ativo      TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuarios_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa),
    UNIQUE KEY uk_usuarios_email_empresa (email, id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_SESSOES (
    id_sessao     BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_usuario    BIGINT UNSIGNED NOT NULL,
    id_empresa    BIGINT UNSIGNED NOT NULL,
    token         VARCHAR(255) NOT NULL,
    ip            VARCHAR(100) NULL,
    device        VARCHAR(200) NULL,
    data_expiracao DATETIME NOT NULL,
    created_at    TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_sessoes_usuario FOREIGN KEY (id_usuario) REFERENCES TB_USUARIOS(id_usuario),
    CONSTRAINT fk_sessoes_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa),
    UNIQUE KEY uk_sessoes_token (token)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- MÓDULO DE CLIENTES E VEÍCULOS
-- =====================================================================

CREATE TABLE TB_CLIENTES (
    id_cliente BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa BIGINT UNSIGNED NOT NULL,
    nome       VARCHAR(120) NOT NULL,
    telefone   VARCHAR(20) NULL,
    email      VARCHAR(150) NULL,
    endereco   VARCHAR(255) NULL,
    cidade     VARCHAR(120) NULL,
    estado     CHAR(2) NULL,
    cep        VARCHAR(10) NULL,
    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_clientes_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_VEICULOS (
    id_veiculo BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa BIGINT UNSIGNED NOT NULL,
    id_cliente BIGINT UNSIGNED NOT NULL,
    placa      VARCHAR(10) NOT NULL,
    modelo     VARCHAR(120) NULL,
    marca      VARCHAR(120) NULL,
    ano        INT NULL,
    created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_veiculos_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_veiculos_cliente FOREIGN KEY (id_cliente) REFERENCES TB_CLIENTES(id_cliente),
    UNIQUE KEY uk_veiculos_placa_empresa (placa, id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- MÓDULO DE PRODUTOS (BATERIAS)
-- =====================================================================

CREATE TABLE TB_BATERIAS (
    id_bateria      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa      BIGINT UNSIGNED NOT NULL,
    codigo          VARCHAR(50)  NOT NULL,
    modelo          VARCHAR(150) NOT NULL,
    amperagem       INT NOT NULL,
    garantia_meses  INT NOT NULL,
    preco_venda     DECIMAL(10,2) NOT NULL,
    preco_custo     DECIMAL(10,2) NULL,
    id_categoria    BIGINT UNSIGNED NULL,
    id_grupo        BIGINT UNSIGNED NULL,
    id_subgrupo     BIGINT UNSIGNED NULL,
    ativo           TINYINT(1) NOT NULL DEFAULT 1,
    created_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_baterias_empresa   FOREIGN KEY (id_empresa)   REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_baterias_categoria FOREIGN KEY (id_categoria) REFERENCES TB_CATEGORIAS(id_categoria),
    CONSTRAINT fk_baterias_grupo     FOREIGN KEY (id_grupo)     REFERENCES TB_GRUPOS(id_grupo),
    CONSTRAINT fk_baterias_subgrupo  FOREIGN KEY (id_subgrupo)  REFERENCES TB_SUBGRUPOS(id_subgrupo),
    UNIQUE KEY uk_baterias_codigo_empresa (codigo, id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- MÓDULO DE ESTOQUE
-- =====================================================================

CREATE TABLE TB_ESTOQUE (
    id_estoque       BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa       BIGINT UNSIGNED NOT NULL,
    id_bateria       BIGINT UNSIGNED NOT NULL,
    quantidade_atual INT NOT NULL DEFAULT 0,
    created_at       TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_estoque_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_estoque_bateria FOREIGN KEY (id_bateria) REFERENCES TB_BATERIAS(id_bateria),
    UNIQUE KEY uk_estoque_bateria_empresa (id_bateria, id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_MOVIMENTACAO_ESTOQUE (
    id_movimentacao BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa      BIGINT UNSIGNED NOT NULL,
    id_bateria      BIGINT UNSIGNED NOT NULL,
    id_usuario      BIGINT UNSIGNED NOT NULL,
    tipo            ENUM('entrada','saida') NOT NULL,
    origem          ENUM('compra','venda','garantia','ajuste') NOT NULL,
    quantidade      INT NOT NULL,
    valor_unitario  DECIMAL(10,2) NULL,
    id_referencia   BIGINT UNSIGNED NULL,
    observacao      VARCHAR(255) NULL,
    created_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_movestoque_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_movestoque_bateria FOREIGN KEY (id_bateria) REFERENCES TB_BATERIAS(id_bateria),
    CONSTRAINT fk_movestoque_usuario FOREIGN KEY (id_usuario) REFERENCES TB_USUARIOS(id_usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- MÓDULO DE ATENDIMENTO / ORDEM DE SERVIÇO
-- =====================================================================

CREATE TABLE TB_ATENDIMENTOS (
    id_atendimento   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa       BIGINT UNSIGNED NOT NULL,
    id_usuario       BIGINT UNSIGNED NOT NULL,
    id_cliente       BIGINT UNSIGNED NOT NULL,
    id_veiculo       BIGINT UNSIGNED NULL,
    data_atendimento DATETIME NOT NULL,
    status           ENUM('aberto','concluido','cancelado') NOT NULL DEFAULT 'aberto',
    observacoes      TEXT NULL,
    created_at       TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_atendimentos_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_atendimentos_usuario FOREIGN KEY (id_usuario) REFERENCES TB_USUARIOS(id_usuario),
    CONSTRAINT fk_atendimentos_cliente FOREIGN KEY (id_cliente) REFERENCES TB_CLIENTES(id_cliente),
    CONSTRAINT fk_atendimentos_veiculo FOREIGN KEY (id_veiculo) REFERENCES TB_VEICULOS(id_veiculo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_ITENS_ATENDIMENTO (
    id_item        BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa     BIGINT UNSIGNED NOT NULL,
    id_atendimento BIGINT UNSIGNED NOT NULL,
    id_bateria     BIGINT UNSIGNED NOT NULL,
    quantidade     INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    valor_total    DECIMAL(10,2) NOT NULL,
    created_at     TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_itensat_empresa     FOREIGN KEY (id_empresa)     REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_itensat_atendimento FOREIGN KEY (id_atendimento) REFERENCES TB_ATENDIMENTOS(id_atendimento),
    CONSTRAINT fk_itensat_bateria     FOREIGN KEY (id_bateria)     REFERENCES TB_BATERIAS(id_bateria)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- MÓDULO FINANCEIRO (EMPRESA)
-- =====================================================================

CREATE TABLE TB_FINALIZADORAS (
    id_finalizadora BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa      BIGINT UNSIGNED NOT NULL,
    nome            VARCHAR(120) NOT NULL,
    tipo            ENUM('entrada','saida','ambos') NOT NULL DEFAULT 'ambos',
    ativo           TINYINT(1) NOT NULL DEFAULT 1,
    created_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_finalizadoras_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_CONTAS_PAGAR (
    id_conta_pagar  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa      BIGINT UNSIGNED NOT NULL,
    id_categoria    BIGINT UNSIGNED NULL,
    id_grupo        BIGINT UNSIGNED NULL,
    id_subgrupo     BIGINT UNSIGNED NULL,
    descricao       VARCHAR(255) NOT NULL,
    valor           DECIMAL(10,2) NOT NULL,
    data_vencimento DATE NOT NULL,
    data_pagamento  DATE NULL,
    id_finalizadora BIGINT UNSIGNED NULL,
    status          ENUM('pendente','pago','cancelado') NOT NULL DEFAULT 'pendente',
    observacao      TEXT NULL,
    created_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_cp_empresa      FOREIGN KEY (id_empresa)      REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_cp_categoria    FOREIGN KEY (id_categoria)    REFERENCES TB_CATEGORIAS(id_categoria),
    CONSTRAINT fk_cp_grupo        FOREIGN KEY (id_grupo)        REFERENCES TB_GRUPOS(id_grupo),
    CONSTRAINT fk_cp_subgrupo     FOREIGN KEY (id_subgrupo)     REFERENCES TB_SUBGRUPOS(id_subgrupo),
    CONSTRAINT fk_cp_finalizadora FOREIGN KEY (id_finalizadora) REFERENCES TB_FINALIZADORAS(id_finalizadora)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_CONTAS_RECEBER (
    id_conta_receber BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa       BIGINT UNSIGNED NOT NULL,
    id_atendimento   BIGINT UNSIGNED NULL,
    id_cliente       BIGINT UNSIGNED NULL,
    id_finalizadora  BIGINT UNSIGNED NULL,
    valor            DECIMAL(10,2) NOT NULL,
    data_vencimento  DATE NOT NULL,
    data_recebimento DATE NULL,
    status           ENUM('pendente','recebido','cancelado') NOT NULL DEFAULT 'pendente',
    observacao       TEXT NULL,
    created_at       TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_cr_empresa      FOREIGN KEY (id_empresa)      REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_cr_atendimento  FOREIGN KEY (id_atendimento)  REFERENCES TB_ATENDIMENTOS(id_atendimento),
    CONSTRAINT fk_cr_cliente      FOREIGN KEY (id_cliente)      REFERENCES TB_CLIENTES(id_cliente),
    CONSTRAINT fk_cr_finalizadora FOREIGN KEY (id_finalizadora) REFERENCES TB_FINALIZADORAS(id_finalizadora)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE TB_FLUXO_CAIXA (
    id_fluxo        BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa      BIGINT UNSIGNED NOT NULL,
    tipo            ENUM('entrada','saida') NOT NULL,
    valor           DECIMAL(10,2) NOT NULL,
    id_finalizadora BIGINT UNSIGNED NULL,
    origem          ENUM('venda','conta_receber','conta_pagar','ajuste','outros') NOT NULL,
    referencia_id   BIGINT UNSIGNED NULL,
    data_movimento  DATETIME NOT NULL,
    observacao      TEXT NULL,
    created_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_fluxo_empresa      FOREIGN KEY (id_empresa)      REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_fluxo_finalizadora FOREIGN KEY (id_finalizadora) REFERENCES TB_FINALIZADORAS(id_finalizadora)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================================
-- (Opcional) MÓDULO DE AUDITORIA GERAL
-- =====================================================================

CREATE TABLE TB_LOG_ACOES (
    id_log          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_empresa      BIGINT UNSIGNED NULL,
    id_usuario      BIGINT UNSIGNED NULL,
    tabela          VARCHAR(100) NOT NULL,
    registro_id     BIGINT UNSIGNED NULL,
    acao            VARCHAR(200) NOT NULL,
    dados_anteriores JSON NULL,
    dados_novos      JSON NULL,
    created_at      TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_log_empresa FOREIGN KEY (id_empresa) REFERENCES TB_EMPRESAS(id_empresa),
    CONSTRAINT fk_log_usuario FOREIGN KEY (id_usuario) REFERENCES TB_USUARIOS(id_usuario)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET FOREIGN_KEY_CHECKS = 1;



/*
DUMP DE DADOS FICTÍCIOS – COMPLETO
*/

INSERT INTO TB_PLANOS (nome_plano, descricao, valor_mensal, limite_usuarios, limite_lojas, ativo)
VALUES
('Starter', 'Plano básico para iniciantes', 49.90, 3, 1, 1),
('Pro', 'Plano completo com relatórios e estoque', 129.90, 10, 2, 1),
('Enterprise', 'Plano ilimitado para grandes grupos', 299.90, NULL, NULL, 1);

INSERT INTO TB_EMPRESAS 
(razao_social, nome_fantasia, cnpj, email_contato, telefone, cidade, estado, cep, status_conta)
VALUES
('Baterias Fortaleza LTDA', 'BF Baterias', '12.345.678/0001-90', 'contato@bfbaterias.com', '(85)90000-0001', 'Fortaleza', 'CE', '60000-000', 'ativa'),
('PowerMax Auto Parts ME', 'PowerMax', '98.765.432/0001-10', 'suporte@powermax.com', '(85)90000-0002', 'Caucaia', 'CE', '61600-000', 'trial'),
('Revisão Elétrica Center SA', 'Eletric Center', '55.123.789/0001-66', 'admin@eletriccenter.com', '(85)90000-0003', 'Maracanaú', 'CE', '61900-000', 'inadimplente');
