-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Tempo de geração: 11/12/2025 às 16:43
-- Versão do servidor: 8.0.44-35
-- Versão do PHP: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `anto4524_db_saas_baterias`
--

DELIMITER $$
--
-- Procedimentos
--
$$

$$

$$

$$

$$

$$

$$

$$

$$

$$

$$

$$

--
-- Funções
--
$$

$$

$$

$$

$$

$$

$$

$$

$$

$$

$$

$$

$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_12_07_202602_create_sys_usuarios_table', 1),
(6, '2025_12_08_create_vw_bi_emp_indicadores_gerais', 2),
(7, '2025_12_08_202605_update_vw_bi_emp_indicadores_gerais', 3);

-- --------------------------------------------------------

--
-- Estrutura para tabela `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sys_usuarios`
--

CREATE TABLE `sys_usuarios` (
  `id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_assinaturas_empresa`
--

CREATE TABLE `tb_assinaturas_empresa` (
  `id_assinatura` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_plano` bigint UNSIGNED NOT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date DEFAULT NULL,
  `tipo_cobranca` enum('mensal','anual') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'mensal',
  `dia_cobranca` tinyint UNSIGNED NOT NULL DEFAULT '1',
  `status` enum('ativa','em_atraso','suspensa','cancelada') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'ativa',
  `em_trial` tinyint(1) NOT NULL DEFAULT '0',
  `data_fim_trial` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_assinaturas_empresa`
--

INSERT INTO `tb_assinaturas_empresa` (`id_assinatura`, `id_empresa`, `id_plano`, `data_inicio`, `data_fim`, `tipo_cobranca`, `dia_cobranca`, `status`, `em_trial`, `data_fim_trial`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2024-01-01', '2024-12-31', 'mensal', 1, 'ativa', 0, NULL, '2025-12-08 17:39:09', '2025-12-08 17:39:09'),
(2, 2, 1, '2025-01-10', NULL, 'mensal', 10, 'ativa', 1, NULL, '2025-12-08 17:39:09', '2025-12-08 17:39:09'),
(3, 3, 3, '2024-05-01', NULL, 'mensal', 5, 'em_atraso', 0, NULL, '2025-12-08 17:39:09', '2025-12-08 17:39:09');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_atendimentos`
--

CREATE TABLE `tb_atendimentos` (
  `id_atendimento` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_usuario` bigint UNSIGNED NOT NULL,
  `id_cliente` bigint UNSIGNED NOT NULL,
  `id_veiculo` bigint UNSIGNED DEFAULT NULL,
  `id_finalizadora` bigint DEFAULT NULL,
  `data_atendimento` datetime NOT NULL,
  `status` enum('aberto','concluido','cancelado') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'aberto',
  `observacoes` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_atendimentos`
--

INSERT INTO `tb_atendimentos` (`id_atendimento`, `id_empresa`, `id_usuario`, `id_cliente`, `id_veiculo`, `id_finalizadora`, `data_atendimento`, `status`, `observacoes`, `created_at`, `updated_at`) VALUES
(5, 1, 1, 1, 1, NULL, '2025-02-01 10:00:00', 'concluido', 'Troca de bateria 60Ah', '2025-12-08 17:43:11', '2025-12-08 17:43:11'),
(6, 1, 2, 2, 2, NULL, '2025-02-02 11:00:00', 'concluido', 'Troca de bateria 70Ah', '2025-12-08 17:43:11', '2025-12-08 17:43:11'),
(7, 2, 3, 3, 3, NULL, '2025-02-03 09:30:00', 'concluido', 'Troca de bateria 50Ah', '2025-12-08 17:43:11', '2025-12-08 17:43:11'),
(8, 3, 4, 4, 4, NULL, '2025-02-04 15:00:00', 'aberto', 'Cliente reclamou de pane', '2025-12-08 17:43:11', '2025-12-08 17:43:11'),
(9, 1, 1, 1, 1, NULL, '2025-12-09 14:41:00', 'concluido', 'Venda de Bateria', '2025-12-09 20:43:44', '2025-12-09 20:43:44'),
(10, 1, 1, 1, 1, NULL, '2025-12-09 14:45:00', 'concluido', 'Troca no endereço Local', '2025-12-09 20:49:38', '2025-12-09 20:49:38'),
(11, 1, 1, 1, 1, NULL, '2025-12-09 12:00:00', 'concluido', 'Compra no Balcão', '2025-12-09 20:52:23', '2025-12-09 20:52:23'),
(12, 4, 5, 5, 5, NULL, '2025-12-09 12:00:00', 'concluido', NULL, '2025-12-09 21:58:23', '2025-12-09 21:58:23'),
(13, 4, 5, 5, 5, NULL, '2025-12-09 12:00:00', 'concluido', 'Venda no local', '2025-12-09 23:02:59', '2025-12-09 23:02:59'),
(14, 4, 5, 5, 5, NULL, '2025-12-10 12:00:00', 'concluido', 'Atendimento no local', '2025-12-10 13:49:23', '2025-12-10 13:49:23'),
(15, 4, 5, 5, 5, NULL, '2025-12-10 12:00:00', 'concluido', 'Venda no balcão', '2025-12-10 14:10:23', '2025-12-10 14:10:23'),
(16, 4, 5, 1, 1, NULL, '2025-02-10 15:30:00', 'concluido', 'Troca de bateria no local', '2025-12-10 15:54:43', '2025-12-10 15:54:43'),
(17, 4, 5, 1, 1, 1, '2025-02-10 15:30:00', 'concluido', 'Troca de bateria no local', '2025-12-10 15:56:04', '2025-12-10 15:56:04'),
(18, 6, 7, 7, 8, NULL, '2025-12-10 12:00:00', 'concluido', 'VENDA', '2025-12-11 01:29:42', '2025-12-11 01:29:42'),
(19, 6, 7, 7, 10, NULL, '2025-12-11 12:00:00', 'concluido', 'Troca de Bateria no local', '2025-12-11 15:10:54', '2025-12-11 15:10:54');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_baterias`
--

CREATE TABLE `tb_baterias` (
  `id_bateria` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `codigo` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `modelo` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `amperagem` int NOT NULL,
  `garantia_meses` int NOT NULL,
  `preco_venda` decimal(10,2) NOT NULL,
  `preco_custo` decimal(10,2) DEFAULT NULL,
  `id_categoria` bigint UNSIGNED DEFAULT NULL,
  `id_grupo` bigint UNSIGNED DEFAULT NULL,
  `id_subgrupo` bigint UNSIGNED DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_baterias`
--

INSERT INTO `tb_baterias` (`id_bateria`, `id_empresa`, `codigo`, `modelo`, `amperagem`, `garantia_meses`, `preco_venda`, `preco_custo`, `id_categoria`, `id_grupo`, `id_subgrupo`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 6, 'BA40', 'Moura MA40', 40, 12, 349.90, 250.00, 1, 1, 1, 1, '2025-12-08 17:40:18', '2025-12-10 17:45:56'),
(2, 6, 'BA60', 'Moura MA60', 60, 18, 469.90, 340.00, 1, 1, 2, 1, '2025-12-08 17:40:18', '2025-12-10 17:45:59'),
(3, 6, 'BA70', 'Heliar Free 70Ah', 70, 24, 599.90, 420.00, 1, 1, 3, 1, '2025-12-08 17:40:18', '2025-12-10 17:47:21'),
(4, 6, 'BA75P', 'Bosch S4 75Ah', 75, 24, 649.90, 480.00, 1, 1, 4, 1, '2025-12-08 17:40:18', '2025-12-10 17:49:06'),
(5, 6, 'BA60P', 'Moura Premium 60Ah', 60, 24, 699.90, 520.00, 1, 2, 6, 1, '2025-12-08 17:40:18', '2025-12-10 17:50:14'),
(6, 4, 'BA80P', 'Heliar Premium 80Ah', 80, 24, 799.90, 590.00, 1, 2, 7, 1, '2025-12-09 06:57:45', '2025-12-10 17:51:31'),
(7, 4, 'BA95A', 'Bosch AGM 95Ah', 95, 24, 1299.90, 950.00, 1, 2, 8, 1, '2025-12-09 13:17:08', '2025-12-10 17:52:35'),
(8, 4, 'M48', 'Heliar EFB 70Ah Start-Stop', 70, 24, 1199.90, 880.00, 1, 3, 11, 1, '2025-12-09 16:38:29', '2025-12-10 17:54:15'),
(9, 6, 'BA80AGM', 'Moura AGM 80Ah', 80, 24, 1399.90, 1020.00, 1, 3, 12, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(10, 6, 'BA60ECO', 'Econobatt 60Ah', 60, 12, 329.90, 230.00, 1, 4, 16, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(11, 6, 'BM5', 'Moura Moto ML5D', 5, 12, 139.90, 90.00, 2, 6, 26, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(12, 6, 'BM7', 'Heliar Moto HF7', 7, 12, 179.90, 120.00, 2, 6, 27, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(13, 6, 'BM8G', 'Gel Moto G8', 8, 12, 229.90, 160.00, 2, 7, 31, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(14, 6, 'BM8AGM', 'AGM Moto 8Ah Premium', 8, 18, 269.90, 190.00, 2, 7, 32, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(15, 6, 'BM12S', 'Scooter Power 12Ah', 12, 18, 299.90, 210.00, 2, 8, 38, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(16, 6, 'BM4C', 'Compacta Moto 4Ah', 4, 12, 119.90, 70.00, 2, 9, 41, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(17, 6, 'BM10OFF', 'Off-Road MX 10Ah', 10, 12, 249.90, 170.00, 2, 10, 46, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(18, 6, 'BP120', 'Moura Caminhão 120Ah', 120, 12, 899.90, 650.00, 3, 11, 51, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(19, 6, 'BP150', 'Heliar Truck 150Ah', 150, 18, 1199.90, 900.00, 3, 11, 52, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(20, 6, 'BP130V', 'VanPro 130Ah', 130, 18, 999.90, 740.00, 3, 12, 56, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(21, 6, 'BP140A', 'AGM Truck 140Ah', 140, 24, 1699.90, 1200.00, 3, 15, 71, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(22, 6, 'BP160I', 'Industrial Power 160Ah', 160, 24, 1899.90, 1300.00, 3, 13, 63, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(23, 6, 'BP120C', 'Frota Comercial 120Ah', 120, 18, 999.90, 750.00, 3, 14, 66, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(24, 6, 'BS12', 'Nobreak 12Ah VRLA', 12, 12, 129.90, 85.00, 4, 16, 76, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(25, 6, 'BS18', 'Nobreak 18Ah Premium', 18, 18, 179.90, 120.00, 4, 16, 78, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(26, 6, 'BS100S', 'Solar AGM 100Ah', 100, 24, 899.90, 620.00, 4, 17, 81, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(27, 6, 'BS150S', 'Solar Gel 150Ah', 150, 24, 1199.90, 850.00, 4, 17, 84, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(28, 6, 'BT50', 'Telecom VRLA 50Ah', 50, 18, 499.90, 350.00, 4, 18, 87, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(29, 6, 'BV100', 'VRLA Estacionária 100Ah', 100, 24, 699.90, 480.00, 4, 19, 92, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(30, 6, 'BG80', 'GEL Estacionária 80Ah', 80, 24, 849.90, 620.00, 4, 20, 97, 1, '2025-12-10 17:55:03', '2025-12-10 17:55:03');

--
-- Acionadores `tb_baterias`
--
DELIMITER $$
CREATE TRIGGER `trg_baterias_after_insert` AFTER INSERT ON `tb_baterias` FOR EACH ROW BEGIN
    INSERT INTO tb_estoque (
        id_empresa,
        id_bateria,
        quantidade_atual
    )
    VALUES (
        NEW.id_empresa,
        NEW.id_bateria,
        0
    );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_categorias`
--

CREATE TABLE `tb_categorias` (
  `id_categoria` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `nome` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_categorias`
--

INSERT INTO `tb_categorias` (`id_categoria`, `id_empresa`, `nome`, `descricao`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 6, 'Automotivo', 'Baterias para carros de passeio, utilitários e veículos leves', 1, '2025-12-08 17:39:55', '2025-12-10 18:58:14'),
(2, 6, 'Baterias para Moto', 'Baterias para motocicletas e scooters', 1, '2025-12-08 17:39:55', '2025-12-10 15:56:02'),
(3, 6, 'Baterias para Caminhões / Veículos Pesados', 'Baterias para veículos pesados, vans e frotas', 1, '2025-12-08 17:39:55', '2025-12-10 15:56:14'),
(4, 6, 'Baterias Estacionárias & Nobreak', 'Baterias estacionárias para UPS, telecom e energia solar', 1, '2025-12-08 17:39:55', '2025-12-10 15:56:55'),
(5, 6, 'Acessórios, Cabos e Componentes', 'Acessórios diversos para instalação e manutenção', 1, '2025-12-08 17:39:55', '2025-12-10 15:57:17'),
(6, 4, 'Baterias Automotivas', 'Baterias Automotivas', 1, '2025-12-09 14:32:19', '2025-12-09 14:51:12'),
(9, 4, 'Baterias para Moto', 'Baterias para Moto', 1, '2025-12-09 14:51:50', '2025-12-09 14:51:50'),
(10, 4, 'Baterias Estacionárias', 'Baterias Estacionárias', 1, '2025-12-09 14:52:02', '2025-12-09 14:52:02'),
(11, 4, 'Acessórios e Cabos', 'Acessórios e Cabos', 1, '2025-12-09 14:52:12', '2025-12-09 14:52:12');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_clientes`
--

CREATE TABLE `tb_clientes` (
  `id_cliente` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `nome` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `endereco` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cidade` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` char(2) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cep` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_clientes`
--

INSERT INTO `tb_clientes` (`id_cliente`, `id_empresa`, `nome`, `telefone`, `email`, `endereco`, `cidade`, `estado`, `cep`, `created_at`, `updated_at`) VALUES
(1, 1, 'Carlos Mendes', '(85)95555-1111', 'carlos@email.com', NULL, 'Fortaleza', 'CE', NULL, '2025-12-08 17:40:24', '2025-12-08 17:40:24'),
(2, 1, 'Ana Costa', '(85)96666-2222', 'ana@email.com', NULL, 'Eusébio', 'CE', NULL, '2025-12-08 17:40:24', '2025-12-08 17:40:24'),
(3, 2, 'Roberto Silva', '(85)97777-3333', NULL, NULL, 'Caucaia', 'CE', NULL, '2025-12-08 17:40:24', '2025-12-08 17:40:24'),
(4, 3, 'Fernanda Rocha', '(85)98888-4444', NULL, NULL, 'Maracanaú', 'CE', NULL, '2025-12-08 17:40:24', '2025-12-08 17:40:24'),
(5, 4, 'Antonio Ronaldo de Paula Nascimento', '85987761553', 'ronaldodepaulasurf@yahoo.com.br', '250 Rua José Severino', 'Eusébio', 'CE', '61762-270', '2025-12-09 06:49:13', '2025-12-09 06:55:05'),
(7, 6, 'MSLZ', '8531312821', 'mslz@mslz.com', 'av oliveira paiva, 170', 'fortaleza', 'ce', '60533360', '2025-12-11 01:28:04', '2025-12-11 01:28:04'),
(8, 6, 'Carlos Henrique da Silva', '11 98845-1020', 'carlos.silva@email.com', 'Rua das Acácias, 120 - Jardim Paulista', 'São Paulo', 'SP', '01452-001', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(9, 6, 'Mariana Torres Almeida', '21 98230-5590', 'mariana.almeida@email.com', 'Av. Atlântica, 2000 - Copacabana', 'Rio de Janeiro', 'RJ', '22030-001', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(10, 6, 'Ricardo Menezes Lopes', '31 99854-3321', 'ricardo.lopes@email.com', 'Rua Serra Negra, 89 - Sagrada Família', 'Belo Horizonte', 'MG', '31030-290', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(11, 6, 'Fernanda de Souza Lima', '41 99741-8800', 'fernanda.lima@email.com', 'Rua XV de Novembro, 550 - Centro', 'Curitiba', 'PR', '80020-310', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(12, 6, 'Ana Carolina Mendes', '48 99920-4712', 'ana.mendes@email.com', 'Rua das Palmeiras, 77 - Estreito', 'Florianópolis', 'SC', '88075-100', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(13, 6, 'Paulo Roberto Teixeira', '51 99133-8890', 'paulo.teixeira@email.com', 'Av. Ipiranga, 450 - Centro', 'Porto Alegre', 'RS', '90010-040', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(14, 6, 'Juliana Araújo Castro', '62 98471-2132', 'juliana.castro@email.com', 'Rua T-63, 908 - Bueno', 'Goiânia', 'GO', '74230-010', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(15, 6, 'Rogério Batista Santos', '71 98740-9981', 'rogerio.santos@email.com', 'Rua Sabino Silva, 140 - Rio Vermelho', 'Salvador', 'BA', '41940-500', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(16, 6, 'Thiago Pereira Matos', '85 98933-1021', 'thiago.matos@email.com', 'Rua Barbosa de Freitas, 600 - Aldeota', 'Fortaleza', 'CE', '60125-020', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(17, 6, 'Bianca Rocha Figueiredo', '98 98870-4413', 'bianca.figueiredo@email.com', 'Av. Litorânea, 950 - Calhau', 'São Luís', 'MA', '65071-377', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(18, 6, 'Marcelo Gomes Andrade', '19 99120-7755', 'marcelo.andrade@email.com', 'Rua Conceição, 330 - Centro', 'Campinas', 'SP', '13010-050', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(19, 6, 'Natália Bezerra Moura', '27 99783-2231', 'natalia.moura@email.com', 'Rua Sete de Setembro, 88 - Centro', 'Vitória', 'ES', '29010-150', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(20, 6, 'Eduardo Lopes Ferreira', '34 98840-9922', 'eduardo.ferreira@email.com', 'Rua Cândido Portinari, 45 - Morada da Colina', 'Uberlândia', 'MG', '38405-332', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(21, 6, 'Patrícia Oliveira Ramos', '67 99115-5601', 'patricia.ramos@email.com', 'Rua 13 de Maio, 210 - Centro', 'Campo Grande', 'MS', '79002-330', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(22, 6, 'Felipe Cardoso Martins', '82 98144-8933', 'felipe.martins@email.com', 'Av. João Machado, 990 - Centro', 'João Pessoa', 'PB', '58013-520', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(23, 6, 'Luciana Ribeiro da Costa', '95 99633-1022', 'luciana.costa@email.com', 'Rua Bento Gonçalves, 1880 - Centro', 'Pelotas', 'RS', '96020-290', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(24, 6, 'Rafael Campos Duarte', '65 98120-7780', 'rafael.duarte@email.com', 'Rua dos Jasmins, 60 - Cidade Alta', 'Cuiabá', 'MT', '78008-430', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(25, 6, 'Tatiane Correia Barbosa', '83 98841-3346', 'tatiane.barbosa@email.com', 'Rua Gen. Osório, 410 - Centro', 'Campina Grande', 'PB', '58400-120', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(26, 6, 'Gustavo Nascimento Pires', '84 99122-6600', 'gustavo.pires@email.com', 'Av. Roberto Freire, 1800 - Ponta Negra', 'Natal', 'RN', '59090-180', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(27, 6, 'Renata Moura Pinheiro', '92 98244-1990', 'renata.pinheiro@email.com', 'Rua dos Lírios, 50 - Adrianópolis', 'Manaus', 'AM', '69057-030', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(28, 6, 'João Pedro Fernandes', '47 99711-8892', 'joao.fernandes@email.com', 'Rua Blumenau, 210 - Centro', 'Joinville', 'SC', '89201-050', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(29, 6, 'Isabela Monteiro Dias', '54 99910-4456', 'isabela.dias@email.com', 'Rua Barão do Rio Branco, 500 - Centro', 'Caxias do Sul', 'RS', '95020-040', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(30, 6, 'Roberto Antônio Farias', '79 98877-1300', 'roberto.farias@email.com', 'Rua Sergipe, 77 - Centro', 'Aracaju', 'SE', '49010-390', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(31, 6, 'Camila Ferreira Duarte', '44 98840-5511', 'camila.duarte@email.com', 'Rua Maringá, 320 - Zona 3', 'Maringá', 'PR', '87010-180', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(32, 6, 'André Luiz Correia', '86 98155-7700', 'andre.correia@email.com', 'Rua Álvaro Mendes, 600 - Centro', 'Teresina', 'PI', '64000-330', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(33, 6, 'Nicole Pacheco Andrade', '73 99742-1289', 'nicole.andrade@email.com', 'Rua Itabuna, 440 - Centro', 'Ilhéus', 'BA', '45600-020', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(34, 6, 'Danilo Cavalcante Souza', '68 99210-3321', 'danilo.souza@email.com', 'Rua Ceará, 22 - Bosque', 'Rio Branco', 'AC', '69900-670', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(35, 6, 'Larissa Ribeiro Guedes', '96 98120-9901', 'larissa.guedes@email.com', 'Av. Getúlio Vargas, 900 - Centro', 'Macapá', 'AP', '68900-070', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(36, 6, 'Henrique Duarte Martins', '63 98444-1120', 'henrique.martins@email.com', 'Rua Tocantins, 310 - Centro', 'Palmas', 'TO', '77001-030', '2025-12-11 10:41:24', '2025-12-11 10:41:24'),
(37, 6, 'Bruna Cristina Machado', '45 99922-8811', 'bruna.machado@email.com', 'Rua Paraná, 88 - Centro', 'Foz do Iguaçu', 'PR', '85851-000', '2025-12-11 10:41:24', '2025-12-11 10:41:24');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_cobrancas_saas`
--

CREATE TABLE `tb_cobrancas_saas` (
  `id_cobranca` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_assinatura` bigint UNSIGNED NOT NULL,
  `periodo_inicio` date NOT NULL,
  `periodo_fim` date NOT NULL,
  `valor_cobranca` decimal(10,2) NOT NULL,
  `data_vencimento` date NOT NULL,
  `status` enum('pendente','pago','cancelado','vencido') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'pendente',
  `criado_em` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `atualizado_em` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_cobrancas_saas`
--

INSERT INTO `tb_cobrancas_saas` (`id_cobranca`, `id_empresa`, `id_assinatura`, `periodo_inicio`, `periodo_fim`, `valor_cobranca`, `data_vencimento`, `status`, `criado_em`, `atualizado_em`) VALUES
(1, 1, 1, '2025-02-01', '2025-02-28', 129.90, '2025-02-10', 'pago', '2025-12-08 17:44:33', '2025-12-08 17:44:33'),
(2, 2, 2, '2025-02-10', '2025-03-09', 49.90, '2025-02-20', 'pendente', '2025-12-08 17:44:33', '2025-12-08 17:44:33'),
(3, 3, 3, '2025-02-05', '2025-03-04', 299.90, '2025-02-15', 'vencido', '2025-12-08 17:44:33', '2025-12-08 17:44:33');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_contas_pagar`
--

CREATE TABLE `tb_contas_pagar` (
  `id_conta_pagar` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_categoria` bigint UNSIGNED DEFAULT NULL,
  `id_grupo` bigint UNSIGNED DEFAULT NULL,
  `id_subgrupo` bigint UNSIGNED DEFAULT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_vencimento` date NOT NULL,
  `data_pagamento` date DEFAULT NULL,
  `id_finalizadora` bigint UNSIGNED DEFAULT NULL,
  `status` enum('pendente','pago','cancelado') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'pendente',
  `observacao` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_contas_pagar`
--

INSERT INTO `tb_contas_pagar` (`id_conta_pagar`, `id_empresa`, `id_categoria`, `id_grupo`, `id_subgrupo`, `descricao`, `valor`, `data_vencimento`, `data_pagamento`, `id_finalizadora`, `status`, `observacao`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, 'Reposição de estoque Moura 60Ah', 4000.00, '2025-02-10', NULL, NULL, 'pendente', NULL, '2025-12-08 17:44:18', '2025-12-08 17:44:18'),
(2, 1, 1, 1, 2, 'Compra de Heliar 70Ah', 5000.00, '2025-02-15', NULL, NULL, 'pendente', NULL, '2025-12-08 17:44:18', '2025-12-08 17:44:18'),
(3, 2, 4, 4, 4, 'Reposição 50Ah', 3500.00, '2025-02-12', NULL, NULL, 'pago', NULL, '2025-12-08 17:44:18', '2025-12-08 17:44:18'),
(4, 4, NULL, NULL, NULL, 'Compra de bateria ID 6', 4300.00, '2026-01-08', '2025-12-10', 2, 'pago', NULL, '2025-12-10 00:05:08', '2025-12-10 13:57:43'),
(5, 4, NULL, NULL, NULL, 'Compra de bateria ID 7', 54600.00, '2026-01-08', '2025-12-10', 2, 'pago', NULL, '2025-12-10 00:05:58', '2025-12-10 13:57:45'),
(6, 4, NULL, NULL, NULL, 'Compra de bateria ID 8', 50050.00, '2026-01-08', '2025-12-10', 2, 'pago', NULL, '2025-12-10 00:06:42', '2025-12-10 13:57:47'),
(7, 4, NULL, NULL, NULL, 'Compra de bateria ID 6', 62400.00, '2026-01-09', '2025-12-10', 2, 'pago', NULL, '2025-12-10 11:09:25', '2025-12-10 14:09:37'),
(8, 6, NULL, NULL, NULL, 'Compra de bateria ID 9', 100.00, '2026-01-10', '2025-12-11', 2, 'pago', NULL, '2025-12-11 09:47:28', '2025-12-11 12:58:35'),
(9, 6, NULL, NULL, NULL, 'Compra de bateria ID 9', 2800.00, '2026-01-10', '2025-12-11', 2, 'pago', NULL, '2025-12-11 09:48:09', '2025-12-11 12:58:32'),
(10, 6, NULL, NULL, NULL, 'Compra de bateria ID 9', 380.00, '2026-01-10', '2025-12-11', 2, 'pago', NULL, '2025-12-11 09:48:45', '2025-12-11 12:58:31'),
(11, 6, NULL, NULL, NULL, 'Compra de bateria ID 9', 350.00, '2026-01-10', '2025-12-11', 2, 'pago', NULL, '2025-12-11 09:56:37', '2025-12-11 12:58:29'),
(12, 6, NULL, NULL, NULL, 'Compra de bateria ID 9', 350.00, '2026-01-10', '2025-12-11', 2, 'pago', NULL, '2025-12-11 09:57:02', '2025-12-11 12:58:27'),
(13, 6, NULL, NULL, NULL, 'Compra de bateria ID 12', 240000.00, '2026-01-10', NULL, NULL, 'pendente', NULL, '2025-12-11 10:34:37', '2025-12-11 10:34:37');

--
-- Acionadores `tb_contas_pagar`
--
DELIMITER $$
CREATE TRIGGER `TG_FLUXO_CAIXA_PAGAMENTO` AFTER UPDATE ON `tb_contas_pagar` FOR EACH ROW BEGIN
    IF NEW.status = 'pago' AND OLD.status <> 'pago' THEN
        INSERT INTO tb_fluxo_caixa (
            id_empresa,
            tipo,
            valor,
            id_finalizadora,
            origem,
            referencia_id,
            data_movimento
        )
        VALUES (
            NEW.id_empresa,
            'saida',
            NEW.valor,
            NEW.id_finalizadora,
            'conta_pagar',
            NEW.id_conta_pagar,
            NOW()
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_contas_receber`
--

CREATE TABLE `tb_contas_receber` (
  `id_conta_receber` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_atendimento` bigint UNSIGNED DEFAULT NULL,
  `id_cliente` bigint UNSIGNED DEFAULT NULL,
  `id_finalizadora` bigint UNSIGNED DEFAULT NULL,
  `valor` decimal(10,2) NOT NULL,
  `data_vencimento` date NOT NULL,
  `data_recebimento` date DEFAULT NULL,
  `status` enum('pendente','recebido','cancelado') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'pendente',
  `observacao` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_contas_receber`
--

INSERT INTO `tb_contas_receber` (`id_conta_receber`, `id_empresa`, `id_atendimento`, `id_cliente`, `id_finalizadora`, `valor`, `data_vencimento`, `data_recebimento`, `status`, `observacao`, `created_at`, `updated_at`) VALUES
(9, 1, 5, 1, 1, 580.00, '2025-02-05', '2025-02-05', 'recebido', NULL, '2025-12-08 17:54:17', '2025-12-08 17:54:17'),
(10, 1, 6, 2, 2, 690.00, '2025-02-06', '2025-02-06', 'pendente', NULL, '2025-12-08 17:55:10', '2025-12-08 17:55:10'),
(11, 2, 7, 3, 1, 490.00, '2025-02-07', '2025-02-07', 'pendente', NULL, '2025-12-08 17:55:57', '2025-12-08 17:55:57'),
(12, 3, 8, 4, 1, 560.00, '2025-02-08', '2025-02-08', 'pendente', NULL, '2025-12-08 17:56:32', '2025-12-08 17:56:32'),
(13, 4, 14, 5, 1, 480.00, '2025-12-13', '2025-12-10', 'recebido', NULL, '2025-12-10 10:49:23', '2025-12-10 13:56:34'),
(14, 4, 14, 5, 1, 1060.00, '2025-12-13', '2025-12-10', 'recebido', NULL, '2025-12-10 10:49:23', '2025-12-10 13:56:38'),
(15, 4, 14, 5, 1, 1740.00, '2025-12-13', '2025-12-10', 'recebido', NULL, '2025-12-10 10:49:23', '2025-12-10 13:56:40'),
(16, 4, 15, 5, NULL, 4800.00, '2025-12-13', NULL, 'pendente', NULL, '2025-12-10 11:10:23', '2025-12-10 11:10:23'),
(17, 4, 16, 1, NULL, 480.00, '2025-02-13', NULL, 'pendente', NULL, '2025-12-10 12:54:43', '2025-12-10 12:54:43'),
(18, 4, 17, 1, NULL, 480.00, '2025-02-13', NULL, 'pendente', NULL, '2025-12-10 12:56:04', '2025-12-10 12:56:04'),
(19, 6, 18, 7, 1, 349.90, '2025-12-13', '2025-12-11', 'recebido', NULL, '2025-12-10 22:29:42', '2025-12-11 12:58:41'),
(20, 6, 19, 7, NULL, 469.90, '2025-12-14', NULL, 'pendente', NULL, '2025-12-11 12:10:54', '2025-12-11 12:10:54');

--
-- Acionadores `tb_contas_receber`
--
DELIMITER $$
CREATE TRIGGER `TG_FLUXO_CAIXA_RECEBIMENTO` AFTER UPDATE ON `tb_contas_receber` FOR EACH ROW BEGIN
    IF NEW.status = 'recebido' AND OLD.status <> 'recebido' THEN
        INSERT INTO tb_fluxo_caixa (
            id_empresa,
            tipo,
            valor,
            id_finalizadora,
            origem,
            referencia_id,
            data_movimento
        )
        VALUES (
            NEW.id_empresa,
            'entrada',
            NEW.valor,
            NEW.id_finalizadora,
            'conta_receber',
            NEW.id_conta_receber,
            NOW()
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_empresas`
--

CREATE TABLE `tb_empresas` (
  `id_empresa` bigint UNSIGNED NOT NULL,
  `razao_social` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `nome_fantasia` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cnpj` varchar(18) COLLATE utf8mb4_general_ci NOT NULL,
  `inscricao_estadual` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email_contato` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `endereco` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cidade` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `estado` char(2) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cep` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status_conta` enum('trial','ativa','inadimplente','suspensa','cancelada') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'trial',
  `data_ativacao` date DEFAULT NULL,
  `data_cancelamento` date DEFAULT NULL,
  `motivo_cancelamento` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_empresas`
--

INSERT INTO `tb_empresas` (`id_empresa`, `razao_social`, `nome_fantasia`, `cnpj`, `inscricao_estadual`, `telefone`, `email_contato`, `endereco`, `cidade`, `estado`, `cep`, `status_conta`, `data_ativacao`, `data_cancelamento`, `motivo_cancelamento`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 'Baterias Fortaleza LTDA', 'BF Baterias', '12.345.678/0001-90', NULL, '(85)90000-0001', 'contato@bfbaterias.com', NULL, 'Fortaleza', 'CE', '60000-000', 'inadimplente', NULL, NULL, NULL, 1, '2025-12-08 17:39:02', '2025-12-08 23:50:17'),
(2, 'PowerMax Auto Parts ME', 'PowerMax', '98.765.432/0001-10', NULL, '(85)90000-0002', 'suporte@powermax.com', NULL, 'Caucaia', 'CE', '61600-000', 'trial', NULL, NULL, NULL, 1, '2025-12-08 17:39:02', '2025-12-08 17:39:02'),
(3, 'Revisão Elétrica Center SA', 'Eletric Center', '55.123.789/0001-66', NULL, '(85)90000-0003', 'admin@eletriccenter.com', NULL, 'Maracanaú', 'CE', '61900-000', 'inadimplente', NULL, NULL, NULL, 1, '2025-12-08 17:39:02', '2025-12-08 17:39:02'),
(4, 'Baterias Fortaleza LTDA', 'Baterias Fortaleza', '00.000.000/0000-00', NULL, '85988880000', 'contato@bateriasfortaleza.com', 'Rua das Flores', 'Fortaleza', 'CE', '60123456', 'trial', NULL, NULL, NULL, 1, '2025-12-08 20:57:08', '2025-12-09 00:13:04'),
(5, 'Baterias Gerais LTDA', 'Baterias Gerais', '00.000.000/0000-01', NULL, '85988880000', 'contato@cc.com', 'Rua das Flores', 'Fortaleza', 'CE', '60123456', 'trial', NULL, NULL, NULL, 1, '2025-12-10 16:15:35', '2025-12-10 16:15:35'),
(6, 'MSLZ', 'Antonio Ronaldo de Paula Nascimento', '03720882000158', NULL, '85987761553', 'ronaldodepaulasurf@yahoo.com.br', 'Rua José Severino', 'Eusébio', 'CE', '61762-270', 'trial', NULL, NULL, NULL, 1, '2025-12-10 16:19:56', '2025-12-10 16:19:56');

--
-- Acionadores `tb_empresas`
--
DELIMITER $$
CREATE TRIGGER `TG_BLOQUEIO_EMPRESA` AFTER UPDATE ON `tb_empresas` FOR EACH ROW BEGIN
    IF NEW.status_conta IN ('inadimplente','suspensa') 
       AND OLD.status_conta NOT IN ('inadimplente','suspensa') THEN
       
        UPDATE tb_usuarios
        SET ativo = 0
        WHERE id_empresa = NEW.id_empresa;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `TG_REATIVAR_EMPRESA` AFTER UPDATE ON `tb_empresas` FOR EACH ROW BEGIN
    IF NEW.status_conta = 'ativa' AND OLD.status_conta <> 'ativa' THEN
        UPDATE tb_usuarios
        SET ativo = 1
        WHERE id_empresa = NEW.id_empresa;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_cria_finalizadoras_padrao` AFTER INSERT ON `tb_empresas` FOR EACH ROW BEGIN

    INSERT INTO tb_finalizadoras (id_empresa, codigo, nome, tipo, ativo)
    VALUES
        (NEW.id_empresa, 1, 'Dinheiro', 'entrada', 1),
        (NEW.id_empresa, 2, 'Cartão Crédito', 'entrada', 1),
        (NEW.id_empresa, 3, 'PIX', 'entrada', 1),
        (NEW.id_empresa, 4, 'Caderneta', 'entrada', 1);

END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_estoque`
--

CREATE TABLE `tb_estoque` (
  `id_estoque` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_bateria` bigint UNSIGNED NOT NULL,
  `quantidade_atual` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_estoque`
--

INSERT INTO `tb_estoque` (`id_estoque`, `id_empresa`, `id_bateria`, `quantidade_atual`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 20, '2025-12-08 17:40:38', '2025-12-08 17:40:38'),
(2, 1, 2, 15, '2025-12-08 17:40:38', '2025-12-08 17:40:38'),
(3, 1, 3, 8, '2025-12-08 17:40:38', '2025-12-08 17:40:38'),
(4, 2, 4, 10, '2025-12-08 17:40:38', '2025-12-08 17:40:38'),
(5, 3, 5, 5, '2025-12-08 17:40:38', '2025-12-08 17:40:38'),
(6, 4, 6, 140, '2025-12-09 20:01:31', '2025-12-10 11:09:25'),
(7, 4, 7, 120, '2025-12-09 20:01:31', '2025-12-10 00:05:58'),
(8, 4, 8, 110, '2025-12-09 20:01:56', '2025-12-10 00:06:42'),
(13, 6, 9, 23, '2025-12-10 17:55:03', '2025-12-11 09:57:02'),
(14, 6, 10, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(15, 6, 11, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(16, 6, 12, 20, '2025-12-10 17:55:03', '2025-12-11 10:34:37'),
(17, 6, 13, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(18, 6, 14, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(19, 6, 15, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(20, 6, 16, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(21, 6, 17, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(22, 6, 18, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(23, 6, 19, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(24, 6, 20, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(25, 6, 21, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(26, 6, 22, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(27, 6, 23, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(28, 6, 24, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(29, 6, 25, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(30, 6, 26, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(31, 6, 27, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(32, 6, 28, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(33, 6, 29, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03'),
(34, 6, 30, 0, '2025-12-10 17:55:03', '2025-12-10 17:55:03');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_finalizadoras`
--

CREATE TABLE `tb_finalizadoras` (
  `id_finalizadora` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `codigo` int NOT NULL,
  `nome` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `tipo` enum('entrada','saida','ambos') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'ambos',
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_finalizadoras`
--

INSERT INTO `tb_finalizadoras` (`id_finalizadora`, `id_empresa`, `codigo`, `nome`, `tipo`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Dinheiro', 'entrada', 1, '2025-12-08 17:43:52', '2025-12-10 13:08:05'),
(2, 1, 2, 'Cartão Crédito', 'entrada', 1, '2025-12-08 17:43:52', '2025-12-10 13:08:11'),
(3, 1, 3, 'PIX', 'entrada', 1, '2025-12-08 17:43:52', '2025-12-10 13:08:15'),
(4, 2, 1, 'Dinheiro', 'entrada', 1, '2025-12-08 17:43:52', '2025-12-10 13:08:25'),
(5, 1, 4, 'Caderneta', 'entrada', 1, '2025-12-08 17:43:52', '2025-12-10 13:08:28'),
(6, 5, 1, 'Dinheiro', 'entrada', 1, '2025-12-10 13:15:35', '2025-12-10 13:15:35'),
(7, 5, 2, 'Cartão Crédito', 'entrada', 1, '2025-12-10 13:15:35', '2025-12-10 13:15:35'),
(8, 5, 3, 'PIX', 'entrada', 1, '2025-12-10 13:15:35', '2025-12-10 13:15:35'),
(9, 5, 4, 'Caderneta', 'entrada', 1, '2025-12-10 13:15:35', '2025-12-10 13:15:35'),
(10, 6, 1, 'Dinheiro', 'entrada', 1, '2025-12-10 13:19:56', '2025-12-10 13:19:56'),
(11, 6, 2, 'Cartão Crédito', 'entrada', 1, '2025-12-10 13:19:56', '2025-12-10 13:19:56'),
(12, 6, 3, 'PIX', 'entrada', 1, '2025-12-10 13:19:56', '2025-12-10 13:19:56'),
(13, 6, 4, 'Caderneta Atualizada', 'entrada', 1, '2025-12-10 13:19:56', '2025-12-10 18:20:56');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_fluxo_caixa`
--

CREATE TABLE `tb_fluxo_caixa` (
  `id_fluxo` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `tipo` enum('entrada','saida') COLLATE utf8mb4_general_ci NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `id_finalizadora` bigint UNSIGNED DEFAULT NULL,
  `origem` enum('venda','conta_receber','conta_pagar','ajuste','outros') COLLATE utf8mb4_general_ci NOT NULL,
  `referencia_id` bigint UNSIGNED DEFAULT NULL,
  `data_movimento` datetime NOT NULL,
  `observacao` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_fluxo_caixa`
--

INSERT INTO `tb_fluxo_caixa` (`id_fluxo`, `id_empresa`, `tipo`, `valor`, `id_finalizadora`, `origem`, `referencia_id`, `data_movimento`, `observacao`, `created_at`) VALUES
(1, 1, 'entrada', 580.00, 1, 'venda', 1, '2025-02-01 10:30:00', NULL, '2025-12-08 17:44:26'),
(2, 1, 'entrada', 690.00, 2, 'venda', 2, '2025-02-02 11:30:00', NULL, '2025-12-08 17:44:26'),
(3, 2, 'entrada', 490.00, 1, 'venda', 3, '2025-02-03 09:45:00', NULL, '2025-12-08 17:44:26'),
(4, 1, 'saida', 4000.00, NULL, 'conta_pagar', 1, '2025-02-10 08:00:00', NULL, '2025-12-08 17:44:26'),
(5, 4, 'entrada', 480.00, 1, 'conta_receber', 13, '2025-12-10 07:56:34', NULL, '2025-12-10 10:56:34'),
(6, 4, 'entrada', 1060.00, 1, 'conta_receber', 14, '2025-12-10 07:56:38', NULL, '2025-12-10 10:56:38'),
(7, 4, 'entrada', 1740.00, 1, 'conta_receber', 15, '2025-12-10 07:56:40', NULL, '2025-12-10 10:56:40'),
(8, 4, 'saida', 4300.00, 2, 'conta_pagar', 4, '2025-12-10 07:57:43', NULL, '2025-12-10 10:57:43'),
(9, 4, 'saida', 54600.00, 2, 'conta_pagar', 5, '2025-12-10 07:57:45', NULL, '2025-12-10 10:57:45'),
(10, 4, 'saida', 50050.00, 2, 'conta_pagar', 6, '2025-12-10 07:57:47', NULL, '2025-12-10 10:57:47'),
(11, 4, 'saida', 62400.00, 2, 'conta_pagar', 7, '2025-12-10 08:09:37', NULL, '2025-12-10 11:09:37'),
(12, 6, 'saida', 350.00, 2, 'conta_pagar', 12, '2025-12-11 06:58:27', NULL, '2025-12-11 09:58:27'),
(13, 6, 'saida', 350.00, 2, 'conta_pagar', 11, '2025-12-11 06:58:29', NULL, '2025-12-11 09:58:29'),
(14, 6, 'saida', 380.00, 2, 'conta_pagar', 10, '2025-12-11 06:58:31', NULL, '2025-12-11 09:58:31'),
(15, 6, 'saida', 2800.00, 2, 'conta_pagar', 9, '2025-12-11 06:58:32', NULL, '2025-12-11 09:58:32'),
(16, 6, 'saida', 100.00, 2, 'conta_pagar', 8, '2025-12-11 06:58:35', NULL, '2025-12-11 09:58:35'),
(17, 6, 'entrada', 349.90, 1, 'conta_receber', 19, '2025-12-11 06:58:41', NULL, '2025-12-11 09:58:41');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_grupos`
--

CREATE TABLE `tb_grupos` (
  `id_grupo` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_categoria` bigint UNSIGNED NOT NULL,
  `nome` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_grupos`
--

INSERT INTO `tb_grupos` (`id_grupo`, `id_empresa`, `id_categoria`, `nome`, `descricao`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 6, 1, 'Linha Leve / Popular', 'Baterias convencionais para carros populares', 1, '2025-12-08 17:40:05', '2025-12-10 17:15:18'),
(2, 6, 1, 'Linha Premium / Alta Performance', 'Baterias premium para veículos com alta carga elétrica', 1, '2025-12-08 17:40:05', '2025-12-10 17:15:22'),
(3, 6, 3, 'AGM / EFB / Start-Stop', 'Tecnologias avançadas para veículos modernos', 1, '2025-12-08 17:40:05', '2025-12-10 17:15:24'),
(4, 6, 4, 'Linha Econômica / Custo-benefício', 'Baterias com melhor custo para manutenção', 1, '2025-12-08 17:40:05', '2025-12-10 17:15:27'),
(5, 6, 2, 'Linha Utilitários / SUVs', 'Baterias para veículos maiores', 1, '2025-12-08 17:40:05', '2025-12-10 17:15:52'),
(6, 6, 2, 'Convencionais / Chumbo-ácido', 'Baterias tradicionais para motos', 1, '2025-12-09 15:55:24', '2025-12-10 17:16:35'),
(7, 6, 2, 'Seladas / VRLA / Gel', 'Baterias seladas de baixa manutenção', 1, '2025-12-10 17:17:26', '2025-12-10 17:17:40'),
(8, 6, 2, 'Alta Performance / Scooter', 'Alta performance para scooters e motos potentes', 1, '2025-12-09 16:09:58', '2025-12-10 17:18:04'),
(9, 6, 2, 'Compactas 3-6Ah', 'Baterias compactas para motos leves', 1, '2025-12-09 16:10:15', '2025-12-10 17:18:24'),
(10, 6, 2, 'Off-Road / Custom', 'Baterias especiais para motos off-road e custom', 1, '2025-12-09 16:10:24', '2025-12-10 17:18:46'),
(11, 6, 3, 'Linha Frota Pesada', 'Baterias pesadas para caminhões', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(12, 6, 3, 'Linha Utilitários / Vans', 'Baterias para vans e utilitários', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(13, 6, 3, 'Linha Agrícola / Industrial', 'Baterias para tratores e máquinas', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(14, 6, 3, 'Linha Uso Comercial', 'Baterias para uso intenso e frotas', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(15, 6, 3, 'Linha Selada / Manutenção Reduzida', 'Baterias seladas pesadas', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(16, 6, 4, 'Nobreak / UPS', 'Baterias pequenas para nobreaks residenciais e comerciais', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(17, 6, 4, 'Energia Solar / Off-Grid', 'Baterias para sistemas solares', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(18, 6, 4, 'Telecom', 'Baterias para sistemas de telecomunicação', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(19, 6, 4, 'VRLA Estacionária', 'Baterias VRLA para uso estacionário', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(20, 6, 4, 'GEL / AGM Estacionária', 'Baterias GEL e AGM estacionárias', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(21, 6, 5, 'Cabos de Bateria', 'Cabos elétricos para baterias automotivas', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(22, 6, 5, 'Terminais e Conectores', 'Terminais positivos e negativos', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(23, 6, 5, 'Carregadores e Manutenção', 'Carregadores e testadores', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(24, 6, 5, 'Suportes e Caixas', 'Suportes, bandejas e caixas para baterias', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51'),
(25, 6, 5, 'Kits de Instalação', 'Kits para instalação completa', 1, '2025-12-10 17:19:51', '2025-12-10 17:19:51');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_historico_licenca`
--

CREATE TABLE `tb_historico_licenca` (
  `id_historico` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_assinatura` bigint UNSIGNED NOT NULL,
  `status_anterior` enum('trial','ativa','inadimplente','suspensa','cancelada') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status_novo` enum('trial','ativa','inadimplente','suspensa','cancelada') COLLATE utf8mb4_general_ci NOT NULL,
  `motivo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `alterado_por_sys_usuario` bigint UNSIGNED DEFAULT NULL,
  `data_alteracao` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_historico_licenca`
--

INSERT INTO `tb_historico_licenca` (`id_historico`, `id_empresa`, `id_assinatura`, `status_anterior`, `status_novo`, `motivo`, `alterado_por_sys_usuario`, `data_alteracao`) VALUES
(1, 3, 3, 'ativa', 'inadimplente', 'Falta de pagamento', NULL, '2025-12-08 17:44:49'),
(2, 1, 1, 'ativa', 'ativa', 'Liberação', NULL, '2025-12-08 23:49:49'),
(3, 1, 1, 'ativa', 'inadimplente', 'Falta de pagamento', NULL, '2025-12-08 23:50:17'),
(4, 1, 1, 'inadimplente', 'inadimplente', 'sem pagar', NULL, '2025-12-09 00:14:55'),
(5, 1, 1, 'inadimplente', 'inadimplente', 'sem pagar', NULL, '2025-12-09 00:15:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_itens_atendimento`
--

CREATE TABLE `tb_itens_atendimento` (
  `id_item` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_atendimento` bigint UNSIGNED NOT NULL,
  `id_bateria` bigint UNSIGNED NOT NULL,
  `quantidade` int NOT NULL,
  `valor_unitario` decimal(10,2) NOT NULL,
  `valor_total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_itens_atendimento`
--

INSERT INTO `tb_itens_atendimento` (`id_item`, `id_empresa`, `id_atendimento`, `id_bateria`, `quantidade`, `valor_unitario`, `valor_total`, `created_at`) VALUES
(13, 1, 5, 1, 1, 580.00, 580.00, '2025-12-08 17:50:33'),
(14, 1, 6, 2, 1, 690.00, 690.00, '2025-12-08 17:51:47'),
(15, 2, 7, 4, 1, 490.00, 490.00, '2025-12-08 17:51:47'),
(16, 3, 8, 5, 1, 560.00, 560.00, '2025-12-08 17:52:29'),
(17, 1, 9, 2, 1, 690.00, 690.00, '2025-12-09 17:43:44'),
(18, 1, 9, 1, 1, 580.00, 580.00, '2025-12-09 17:43:44'),
(19, 1, 10, 2, 1, 690.00, 690.00, '2025-12-09 17:49:38'),
(20, 1, 10, 3, 1, 1200.00, 1200.00, '2025-12-09 17:49:38'),
(21, 1, 11, 2, 1, 690.00, 690.00, '2025-12-09 17:52:23'),
(22, 4, 12, 6, 2, 480.00, 960.00, '2025-12-09 18:58:23'),
(23, 4, 13, 6, 1, 480.00, 480.00, '2025-12-09 20:02:59'),
(24, 4, 13, 8, 1, 680.00, 680.00, '2025-12-09 20:02:59'),
(25, 4, 14, 6, 1, 480.00, 480.00, '2025-12-10 10:49:23'),
(26, 4, 14, 7, 1, 580.00, 580.00, '2025-12-10 10:49:23'),
(27, 4, 14, 8, 1, 680.00, 680.00, '2025-12-10 10:49:23'),
(28, 4, 15, 6, 10, 480.00, 4800.00, '2025-12-10 11:10:23'),
(29, 4, 16, 1, 1, 480.00, 480.00, '2025-12-10 12:54:43'),
(30, 4, 17, 1, 1, 480.00, 480.00, '2025-12-10 12:56:04'),
(31, 6, 18, 1, 1, 349.90, 349.90, '2025-12-10 22:29:42'),
(32, 6, 19, 2, 1, 469.90, 469.90, '2025-12-11 12:10:54');

--
-- Acionadores `tb_itens_atendimento`
--
DELIMITER $$
CREATE TRIGGER `TG_FINANCEIRO_CR_ATENDIMENTO` AFTER INSERT ON `tb_itens_atendimento` FOR EACH ROW BEGIN
    DECLARE total DECIMAL(10,2);

    -- Calcular valor total da OS
    SELECT SUM(valor_total) INTO total
    FROM tb_itens_atendimento
    WHERE id_atendimento = NEW.id_atendimento;

    INSERT INTO tb_contas_receber (
        id_empresa,
        id_atendimento,
        id_cliente,
        valor,
        data_vencimento,
        status
    )
    SELECT 
        a.id_empresa,
        a.id_atendimento,
        a.id_cliente,
        total,
        DATE(a.data_atendimento + INTERVAL 3 DAY),
        'pendente'
    FROM tb_atendimentos a
    WHERE a.id_atendimento = NEW.id_atendimento;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_log_acoes`
--

CREATE TABLE `tb_log_acoes` (
  `id_log` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED DEFAULT NULL,
  `id_usuario` bigint UNSIGNED DEFAULT NULL,
  `tabela` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `registro_id` bigint UNSIGNED DEFAULT NULL,
  `acao` varchar(200) COLLATE utf8mb4_general_ci NOT NULL,
  `dados_anteriores` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `dados_novos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_movimentacao_estoque`
--

CREATE TABLE `tb_movimentacao_estoque` (
  `id_movimentacao` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_bateria` bigint UNSIGNED NOT NULL,
  `id_usuario` bigint UNSIGNED NOT NULL,
  `tipo` enum('entrada','saida') COLLATE utf8mb4_general_ci NOT NULL,
  `origem` enum('compra','venda','garantia','ajuste') COLLATE utf8mb4_general_ci NOT NULL,
  `quantidade` int NOT NULL,
  `valor_unitario` decimal(10,2) DEFAULT NULL,
  `id_referencia` bigint UNSIGNED DEFAULT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_movimentacao_estoque`
--

INSERT INTO `tb_movimentacao_estoque` (`id_movimentacao`, `id_empresa`, `id_bateria`, `id_usuario`, `tipo`, `origem`, `quantidade`, `valor_unitario`, `id_referencia`, `observacao`, `created_at`) VALUES
(6, 1, 1, 1, 'entrada', 'compra', 10, 400.00, NULL, NULL, '2025-12-08 17:43:04'),
(7, 1, 1, 1, 'saida', 'venda', 1, 580.00, NULL, NULL, '2025-12-08 17:43:04'),
(8, 1, 2, 2, 'saida', 'venda', 1, 690.00, NULL, NULL, '2025-12-08 17:43:04'),
(9, 2, 4, 3, 'entrada', 'compra', 10, 350.00, NULL, NULL, '2025-12-08 17:43:04'),
(10, 3, 5, 4, 'saida', 'venda', 1, 560.00, NULL, NULL, '2025-12-08 17:43:04'),
(11, 4, 1, 5, 'entrada', 'ajuste', 5, 300.00, NULL, 'Ajuste inicial de estoque', '2025-12-09 03:56:43'),
(12, 4, 6, 5, 'entrada', 'ajuste', 5, 300.00, NULL, 'Ajuste inicial de estoque', '2025-12-09 03:58:13'),
(13, 4, 5, 5, 'entrada', 'ajuste', 5, 300.00, NULL, 'Ajuste inicial de estoque', '2025-12-09 11:11:57'),
(14, 1, 5, 1, 'entrada', 'ajuste', 5, 300.00, NULL, 'Ajuste inicial de estoque', '2025-12-09 19:33:05'),
(15, 1, 1, 1, 'entrada', 'ajuste', 5, 400.00, NULL, 'Ajuste inicial de estoque', '2025-12-09 19:39:02'),
(16, 1, 3, 1, 'entrada', 'compra', 18, 780.00, NULL, 'Compra de Mercadoria para venda', '2025-12-09 19:41:33'),
(17, 4, 7, 5, 'saida', 'venda', 10, 460.00, NULL, 'Venda no balcão', '2025-12-09 20:03:41'),
(18, 4, 6, 5, 'entrada', 'compra', 1, 500.00, NULL, 'Compra para comercialização', '2025-12-09 20:45:56'),
(19, 4, 6, 5, 'entrada', 'compra', 10, 430.00, NULL, 'Compras para comercialização', '2025-12-10 00:05:08'),
(20, 4, 7, 5, 'entrada', 'compra', 120, 455.00, NULL, 'Compras para comercialização', '2025-12-10 00:05:58'),
(21, 4, 8, 5, 'entrada', 'compra', 110, 455.00, NULL, 'Compras para comercialisação', '2025-12-10 00:06:42'),
(22, 4, 6, 5, 'entrada', 'compra', 130, 480.00, NULL, 'Compras para comercialização', '2025-12-10 11:09:25'),
(23, 6, 9, 7, 'entrada', 'compra', 10, 10.00, NULL, 'Compra para Comercialização', '2025-12-11 09:47:28'),
(24, 6, 9, 7, 'entrada', 'compra', 10, 280.00, NULL, 'Compra para comercialização', '2025-12-11 09:48:09'),
(25, 6, 9, 7, 'entrada', 'compra', 1, 380.00, NULL, 'Compras', '2025-12-11 09:48:45'),
(26, 6, 9, 7, 'entrada', 'compra', 1, 350.00, NULL, 'Compras para comercialização', '2025-12-11 09:56:37'),
(27, 6, 9, 7, 'entrada', 'compra', 1, 350.00, NULL, 'Compras para comercialização', '2025-12-11 09:57:02'),
(28, 6, 12, 7, 'entrada', 'compra', 20, 12000.00, NULL, 'Compras para comercialização', '2025-12-11 10:34:37');

--
-- Acionadores `tb_movimentacao_estoque`
--
DELIMITER $$
CREATE TRIGGER `TG_ESTOQUE_MOV_DELETE` AFTER DELETE ON `tb_movimentacao_estoque` FOR EACH ROW BEGIN
    IF OLD.tipo = 'entrada' THEN
        UPDATE tb_estoque
        SET quantidade_atual = quantidade_atual - OLD.quantidade
        WHERE id_empresa = OLD.id_empresa
          AND id_bateria = OLD.id_bateria;
    ELSEIF OLD.tipo = 'saida' THEN
        UPDATE tb_estoque
        SET quantidade_atual = quantidade_atual + OLD.quantidade
        WHERE id_empresa = OLD.id_empresa
          AND id_bateria = OLD.id_bateria;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `TG_ESTOQUE_MOV_INSERT` AFTER INSERT ON `tb_movimentacao_estoque` FOR EACH ROW BEGIN
    -- Se ainda não existir o registro de estoque, criar
    INSERT INTO tb_estoque (id_empresa, id_bateria, quantidade_atual)
    VALUES (NEW.id_empresa, NEW.id_bateria, 0)
    ON DUPLICATE KEY UPDATE id_estoque = id_estoque;

    -- Atualizar estoque conforme o tipo
    IF NEW.tipo = 'entrada' THEN
        UPDATE tb_estoque
        SET quantidade_atual = quantidade_atual + NEW.quantidade
        WHERE id_empresa = NEW.id_empresa
          AND id_bateria = NEW.id_bateria;
    ELSEIF NEW.tipo = 'saida' THEN
        UPDATE tb_estoque
        SET quantidade_atual = quantidade_atual - NEW.quantidade
        WHERE id_empresa = NEW.id_empresa
          AND id_bateria = NEW.id_bateria;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `TG_ESTOQUE_MOV_UPDATE` AFTER UPDATE ON `tb_movimentacao_estoque` FOR EACH ROW BEGIN
    -- Reverter movimento antigo
    IF OLD.tipo = 'entrada' THEN
        UPDATE tb_estoque
        SET quantidade_atual = quantidade_atual - OLD.quantidade
        WHERE id_empresa = OLD.id_empresa
          AND id_bateria = OLD.id_bateria;
    ELSE
        UPDATE tb_estoque
        SET quantidade_atual = quantidade_atual + OLD.quantidade
        WHERE id_empresa = OLD.id_empresa
          AND id_bateria = OLD.id_bateria;
    END IF;

    -- Aplicar novo movimento
    IF NEW.tipo = 'entrada' THEN
        UPDATE tb_estoque
        SET quantidade_atual = quantidade_atual + NEW.quantidade
        WHERE id_empresa = NEW.id_empresa
          AND id_bateria = NEW.id_bateria;
    ELSE
        UPDATE tb_estoque
        SET quantidade_atual = quantidade_atual - NEW.quantidade
        WHERE id_empresa = NEW.id_empresa
          AND id_bateria = NEW.id_bateria;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `TG_FINANCEIRO_CP_COMPRA` AFTER INSERT ON `tb_movimentacao_estoque` FOR EACH ROW BEGIN
    IF NEW.origem = 'compra' THEN
        INSERT INTO tb_contas_pagar (
            id_empresa,
            descricao,
            valor,
            data_vencimento,
            status
        )
        VALUES (
            NEW.id_empresa,
            CONCAT('Compra de bateria ID ', NEW.id_bateria),
            NEW.valor_unitario * NEW.quantidade,
            DATE(NOW() + INTERVAL 30 DAY),
            'pendente'
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_pagamentos_atendimento`
--

CREATE TABLE `tb_pagamentos_atendimento` (
  `id_pagamento` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_atendimento` bigint UNSIGNED NOT NULL,
  `id_finalizadora` bigint UNSIGNED NOT NULL,
  `valor_total` decimal(10,2) NOT NULL,
  `data_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_pagamentos_saas`
--

CREATE TABLE `tb_pagamentos_saas` (
  `id_pagamento` bigint UNSIGNED NOT NULL,
  `id_cobranca` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `valor_pago` decimal(10,2) NOT NULL,
  `data_pagamento` datetime NOT NULL,
  `meio_pagamento` enum('boleto','cartao_credito','pix','transferencia','outros') COLLATE utf8mb4_general_ci NOT NULL,
  `codigo_transacao` varchar(150) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_pagamentos_saas`
--

INSERT INTO `tb_pagamentos_saas` (`id_pagamento`, `id_cobranca`, `id_empresa`, `valor_pago`, `data_pagamento`, `meio_pagamento`, `codigo_transacao`, `observacao`, `created_at`) VALUES
(1, 1, 1, 129.90, '2025-02-05 14:00:00', 'cartao_credito', NULL, NULL, '2025-12-08 17:44:40');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_planos`
--

CREATE TABLE `tb_planos` (
  `id_plano` bigint UNSIGNED NOT NULL,
  `nome_plano` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descricao` text COLLATE utf8mb4_general_ci,
  `valor_mensal` decimal(10,2) NOT NULL,
  `limite_usuarios` int DEFAULT NULL,
  `limite_lojas` int DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_planos`
--

INSERT INTO `tb_planos` (`id_plano`, `nome_plano`, `descricao`, `valor_mensal`, `limite_usuarios`, `limite_lojas`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 'Starter', 'Plano básico para iniciantes', 49.90, 3, 1, 1, '2025-12-08 17:38:55', '2025-12-08 17:38:55'),
(2, 'Pro', 'Plano completo com relatórios e estoque', 129.90, 10, 2, 1, '2025-12-08 17:38:55', '2025-12-08 17:38:55'),
(3, 'Enterprise', 'Plano ilimitado para grandes grupos', 299.90, NULL, NULL, 1, '2025-12-08 17:38:55', '2025-12-08 17:38:55');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_recuperacao_senha`
--

CREATE TABLE `tb_recuperacao_senha` (
  `id_recuperacao` bigint UNSIGNED NOT NULL,
  `tipo_usuario` enum('SYS','EMPRESA') NOT NULL,
  `id_usuario` bigint UNSIGNED DEFAULT NULL,
  `email` varchar(150) NOT NULL,
  `token` varchar(100) NOT NULL,
  `expira_em` datetime NOT NULL,
  `usado` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `tb_recuperacao_senha`
--

INSERT INTO `tb_recuperacao_senha` (`id_recuperacao`, `tipo_usuario`, `id_usuario`, `email`, `token`, `expira_em`, `usado`, `created_at`, `updated_at`) VALUES
(1, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'U6o5iXzcckUQZPYhJbowKLwjevkV3ilQSHFxhoumWNU5d6dbHcUmGOSyQr4X7S58', '2025-12-10 20:53:24', 1, '2025-12-10 22:53:24', '2025-12-11 22:33:45'),
(2, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '89AeOi8dM3x1PDeJMmIK4qIodGsRvvCK0MSIOOntdmRWCWpfqw0sCPatZeSYWPhD', '2025-12-10 20:59:24', 1, '2025-12-10 22:59:24', '2025-12-11 22:33:45'),
(3, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '5KDcWWklRMQtyqColJ6Owg5BEmZ4uLk7QatHhUp3dYMXHtIzRHrwhCVwXOw4QPYU', '2025-12-10 21:02:26', 1, '2025-12-10 23:02:26', '2025-12-11 22:33:45'),
(4, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'S61IEmdRe0I9na0ial1w2TbfmtsaHww57ZUlndlCCVy6gWc6hK5cap1HFRXSeIZi', '2025-12-10 21:03:50', 1, '2025-12-10 23:03:50', '2025-12-11 22:33:45'),
(5, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '0IOPhgyQHz6bP0Uas0wlBcsvkuqSC5L7jcWeg4yBa5q17HHxGaoru6wbBipwIBEo', '2025-12-10 21:08:41', 1, '2025-12-10 23:08:41', '2025-12-11 22:33:45'),
(6, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'LXNkvTcHrW4IOmpJkGPgygEI2uDAnoXF1CVsc4EdbUc88BZvN2H21nAievmmfhQM', '2025-12-10 21:17:11', 1, '2025-12-10 23:17:11', '2025-12-11 22:33:45'),
(7, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'w89xIFue1vnu68c0k7DnqcBiWOWvLIHuADC70Xmb7dVgiMgpLzEJZHTSdFYzjOX7', '2025-12-10 21:17:23', 1, '2025-12-10 23:17:23', '2025-12-11 22:33:45'),
(8, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'WwAAWCbZnfTv5MXEDHbWmIEk484SlsnaUOSzEx9dfxEeGiezY8wb5Br62COTtAqt', '2025-12-10 21:17:57', 1, '2025-12-10 23:17:57', '2025-12-11 22:33:45'),
(9, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 's7IE3FeomWrIS3SHgztKsWdYz3cvaPk8XgGJ29o3LCoaKfWYzEhpKInss8YynUDp', '2025-12-10 21:18:17', 1, '2025-12-10 23:18:17', '2025-12-11 22:33:45'),
(10, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'JY8FSbzrkP3UuqUpvvRFaM0KbFfSXD3xpKZ3Ac1juuCxY8DM7wrVaFBIPevJesIv', '2025-12-10 21:18:28', 1, '2025-12-10 23:18:28', '2025-12-11 22:33:45'),
(11, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '0zm4h0ypYnlGI470CzJD8f2R9ASL59nL2xfRdjJCdTL6JSO1gcuxlmdb9g4r4utB', '2025-12-10 21:19:18', 1, '2025-12-10 23:19:18', '2025-12-11 22:33:45'),
(12, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'XUoWLLXZH6HIcUYPu1WMGp71N2mYgSwXGqDIvK82xJ6dIm8QdC39M6Ulogb76afi', '2025-12-10 21:20:42', 1, '2025-12-10 23:20:42', '2025-12-11 22:33:45'),
(13, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'xTlpbaBxsa29WAQ4lHU5D3WL2xD0FN0xRXlaqCDoMlfJrxGalTvDhbb2Sq2uslxk', '2025-12-10 21:24:39', 1, '2025-12-10 23:24:39', '2025-12-11 22:33:45'),
(14, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'jAZNeEgchQTXV80QOnYEfaPaier3jCQIgUBF7LAmALTPcs2DVVMRZimQOpheNeAd', '2025-12-10 23:23:37', 1, '2025-12-11 01:23:37', '2025-12-11 22:33:45'),
(15, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'ADkoqRh8fLxqgchptsqFiwd3g04GMdh0cVsyquIHGY7QaSlbIDBPYOaDNbMAE2hd', '2025-12-11 19:16:10', 1, '2025-12-11 21:16:10', '2025-12-11 22:33:45'),
(16, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'qAxhddLgCbKn7usH5OAXjq2MrCdIKGB9edj7GYpGULP5VK5sdF7A51pgkEItvxnQ', '2025-12-11 19:25:41', 1, '2025-12-11 21:25:41', '2025-12-11 22:33:45'),
(17, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'zBFghOKtXVggHG7rfkDh3wcsEym9wEcbIcc3z6kUsehX1KouykTDxNOPDImQKEpu', '2025-12-11 19:30:47', 1, '2025-12-11 21:30:47', '2025-12-11 22:33:45'),
(18, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'jYqn5rdOfieAmLPHkQsWkSwE4iQgz5dlXTqklyuHxc2MDBPBe6csXveDkYUpsIEc', '2025-12-11 19:31:25', 1, '2025-12-11 21:31:25', '2025-12-11 22:33:45'),
(19, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '1iwHR5o9fvP7XilbjxGTwfSl51kzwQoUkU9EepsytgZ5qY9CY07hNTnDboU0iOgB', '2025-12-11 19:37:24', 1, '2025-12-11 21:37:24', '2025-12-11 22:33:45'),
(20, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'j3ZTxT9D5hQvkN9YLn9ZYmBkU7m3S1OxhkTFEp6iBVvbSKkms2B7PfdtVVnnKOK7', '2025-12-11 19:41:08', 1, '2025-12-11 21:41:08', '2025-12-11 22:33:45'),
(21, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'f6viIxfLUvw35iTEKQz7HllYZAMHOIQVDfJBFD41McYA1Vznk5w7LHmrRBph5YKv', '2025-12-11 19:43:30', 1, '2025-12-11 21:43:30', '2025-12-11 22:33:45'),
(22, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'KjiFD9EBIOCCNUMMV8SaUEa50rG4ghWRDpzF0viQPDKMGvVNAXqBhY1v8fiuyMqz', '2025-12-11 19:43:43', 1, '2025-12-11 21:43:43', '2025-12-11 22:33:45'),
(23, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'OyV68NL6lmXscwX6DMzUxp4ocRAkibLIGyOW7zA5CiUHQZtZA1f1UFw6uiYyaQTn', '2025-12-11 19:43:48', 1, '2025-12-11 21:43:48', '2025-12-11 22:33:45'),
(24, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'aQcxS9fkLN6Wcg2iUbBFGTEBTXl112hbEF7BdsoJqq37NVOMBC55ASZfnfqGHu2e', '2025-12-11 19:46:17', 1, '2025-12-11 21:46:17', '2025-12-11 22:33:45'),
(25, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '6ApSj5rNVfNSUsFeZp9WZNYve2wh9TwIVXFPPJWbQb4WOZ6ZUyX7lZGUOQIjMGYz', '2025-12-11 19:48:52', 1, '2025-12-11 21:48:52', '2025-12-11 22:33:45'),
(26, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'LxPI7LIM9upJlqjBlz0Oz2DKpep4Y0cG4GPV24npAyR7b6Hb4rpwWZCC9KnmjMju', '2025-12-11 19:49:28', 1, '2025-12-11 21:49:28', '2025-12-11 22:33:45'),
(27, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '2yr5rPNskxjfx4GbXntcy53VgShgvR8XzSQsUpckkYXAebwxSuz1tv8sQ93IMKO7', '2025-12-11 19:49:45', 1, '2025-12-11 21:49:45', '2025-12-11 22:33:45'),
(28, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'YYXm53nRIdYMAVhsBo54xXeeA770YnN1C3fiqYhgKfvGLl0IjXOoNKv93oag8AYD', '2025-12-11 19:51:37', 1, '2025-12-11 21:51:37', '2025-12-11 22:33:45'),
(29, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'ETMM4BLIAqc3XVvIUpBFtncVtltH6flbXIBYW9nMkYe3RYoX86iW3jwJ9BzZUB1B', '2025-12-11 19:53:53', 1, '2025-12-11 21:53:53', '2025-12-11 22:33:45'),
(30, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '3JpOkOVxMEZUQpZTiCb8AVbvk0Ms4Pxm234RuVKQJHsWpn3wERfefUIRtyN7Djr6', '2025-12-11 19:55:20', 1, '2025-12-11 21:55:20', '2025-12-11 22:33:45'),
(31, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'lsKV10sIRjmtC6aHPQbRnr1XjAD37rYcWl2z8ntpqUohZ7jNke4mVeXFtMtvsm71', '2025-12-11 19:55:43', 1, '2025-12-11 21:55:43', '2025-12-11 22:33:45'),
(32, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'v9voewPSDOxZQxT5yKWsB9DSd4HlJxhnZ04xhrWT2bofzP5sPHOovacKRhYER8xR', '2025-12-11 19:56:11', 1, '2025-12-11 21:56:11', '2025-12-11 22:33:45'),
(33, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'QKPKVmYZikavLoJf2BjTjT7ZtulCQNMMNYjQ5aJlt1RYnAXGg1q80mKk6EsQrsQ6', '2025-12-11 19:56:46', 1, '2025-12-11 21:56:46', '2025-12-11 22:33:45'),
(34, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'rGS52hXwUPzciUkifkxd3Ng3RwnBdztMTeFKtCRb7D0Robiqiq9shxk9EPThvdFE', '2025-12-11 19:58:49', 1, '2025-12-11 21:58:49', '2025-12-11 22:33:45'),
(35, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'PqbRiJOHME69inmRD9qI1uFWVlBbI483bgEKkmj2pJPhWhwpNREQJ1jNJIQoFIeu', '2025-12-11 19:59:26', 1, '2025-12-11 21:59:26', '2025-12-11 22:33:45'),
(36, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'J4i7cexhS8mkauA1d5kKDJGTL7a6yn07BJ2JAbKcZ3AfxKR9PoojxDGhPxHCkX8P', '2025-12-11 20:00:50', 1, '2025-12-11 22:00:50', '2025-12-11 22:33:45'),
(37, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'dd2SJusamEhyVIBtgz8GqXIWCrbCbxMneOXSCSPcademwxT0RO8RiWc9xY8CJGWs', '2025-12-11 20:03:30', 1, '2025-12-11 22:03:30', '2025-12-11 22:33:45'),
(38, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'xnpMOQXhEHpQyNPBkEVIAOAUz4qvU67hDETcGEhUV4QBzWOlzI9GWPXzl8zn6GlD', '2025-12-11 20:05:16', 1, '2025-12-11 22:05:16', '2025-12-11 22:33:45'),
(39, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '15TNnBZanB1YxwTiE866j280SKFb8bgx9uIX5uKYveIKtb8bp3XbPdaCnQymVLCd', '2025-12-11 20:20:02', 1, '2025-12-11 22:20:02', '2025-12-11 22:33:45'),
(40, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '55RAfyPb9rOAHVV3qsrZRnud86PwCO6tCtohaL8tUG6lS6pIhBgPlh8fzIaCLnFy', '2025-12-11 20:22:09', 1, '2025-12-11 22:22:09', '2025-12-11 22:33:45'),
(41, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'oBHxipOyLy2fPuk4OLDDgVICUZIVVbD1Cylk6z5GbPr97A0izqZerOIlFXHrVoVy', '2025-12-11 20:24:59', 1, '2025-12-11 22:24:59', '2025-12-11 22:33:45'),
(42, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', 'ijuJJvjSxAhUNydKSlnGu2llkWdZfZaKjcCTefCCqzkcV0v7Hy5qnYDKZfTQQBmF', '2025-12-11 20:32:36', 1, '2025-12-11 22:32:36', '2025-12-11 22:33:45'),
(43, 'EMPRESA', 7, 'ronaldodepaulasurf@yahoo.com.br', '5Hnu70Sjv1dkI9zPL34DtfZEYoqW548L5e9K5oR1cwGhhRCWfi5d1yTBzZQr6ox3', '2025-12-11 20:33:45', 0, '2025-12-11 22:33:45', '2025-12-11 22:33:45');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_sessoes`
--

CREATE TABLE `tb_sessoes` (
  `id_sessao` bigint UNSIGNED NOT NULL,
  `id_usuario` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `device` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `data_expiracao` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_sessoes`
--

INSERT INTO `tb_sessoes` (`id_sessao`, `id_usuario`, `id_empresa`, `token`, `ip`, `device`, `data_expiracao`, `created_at`) VALUES
(1, 5, 4, 'b66388b2-361b-4af1-977f-bade463c6a34', '127.0.0.1', 'registro_publico', '2025-12-08 22:57:08', '2025-12-08 20:57:08'),
(2, 5, 4, '06e85da5-f692-4b21-a5df-64bc70d856f6', '127.0.0.1', 'postman', '2025-12-08 22:57:22', '2025-12-08 17:57:22'),
(3, 5, 4, '53c7f44d-740e-4c08-a4bc-a9be87faf47e', '45.238.114.153', 'postman', '2025-12-09 01:34:26', '2025-12-08 17:34:26'),
(4, 5, 4, '77b2c370-8030-42d5-ba8c-7f7767473761', '45.238.114.153', 'postman', '2025-12-09 09:25:35', '2025-12-09 01:25:35'),
(5, 5, 4, '4761ff68-e84d-4594-9dd0-635a9d28a953', '127.0.0.1', 'browser', '2025-12-09 09:40:06', '2025-12-09 01:40:12'),
(6, 5, 4, 'a479aa48-410b-4cf3-865b-f3a7fcef2ad1', '45.238.114.153', 'postman', '2025-12-09 09:41:58', '2025-12-09 01:41:58'),
(7, 5, 4, '96e00b5d-13cc-47ed-ad15-766d8aed3624', '127.0.0.1', 'browser', '2025-12-09 11:39:01', '2025-12-09 03:39:07'),
(8, 5, 4, '020e21f9-3b80-4f35-826f-02bb489403e7', '127.0.0.1', 'browser', '2025-12-09 11:39:34', '2025-12-09 03:39:40'),
(9, 5, 4, '34790746-7abf-4ac8-a34c-71339cbf49bd', '127.0.0.1', 'browser', '2025-12-09 11:40:03', '2025-12-09 03:40:09'),
(10, 5, 4, 'b3f769ad-67a5-4389-aaf3-357be1be851e', '45.238.114.153', 'postman', '2025-12-09 11:41:11', '2025-12-09 03:41:11'),
(11, 5, 4, '0c357616-2e77-440d-8329-c6a8f939dd30', '45.238.114.153', 'browser', '2025-12-09 11:42:19', '2025-12-09 03:42:19'),
(12, 5, 4, '373e9cdf-06d7-4b62-abb4-98cad2bfb1f0', '45.238.114.153', 'browser', '2025-12-09 11:42:25', '2025-12-09 03:42:25'),
(13, 5, 4, 'de3c04b6-b766-4cff-9755-eb93a37290cd', '45.238.114.153', 'browser', '2025-12-09 11:42:31', '2025-12-09 03:42:31'),
(14, 5, 4, 'c47d2148-af3d-4804-9bee-51db2d4334b4', '45.238.114.153', 'browser', '2025-12-09 11:42:58', '2025-12-09 03:42:58'),
(15, 5, 4, 'e84da3a1-9093-44e2-9579-1f44518e8a97', '45.238.114.153', 'browser', '2025-12-09 11:44:20', '2025-12-09 03:44:20'),
(16, 5, 4, '5e2e39bb-9bc7-48e0-98b2-f71e5c260a38', '45.238.114.153', 'postman', '2025-12-09 11:52:27', '2025-12-09 03:52:27'),
(18, 5, 4, 'f5847a00-77b0-406f-9add-93335adb214c', '201.49.34.88', 'postman', '2025-12-09 20:53:36', '2025-12-09 12:53:36'),
(21, 1, 1, '67850d77-49da-4f6f-b4cb-6a65f85454b0', '201.49.34.88', 'browser', '2025-12-09 22:34:46', '2025-12-09 14:34:46'),
(22, 1, 1, '8126e8eb-4a7d-4e27-813c-54547c135bea', '201.49.34.88', 'postman', '2025-12-09 22:37:12', '2025-12-09 14:37:12'),
(24, 1, 1, '8524a6f0-dea8-4f9c-b642-dbe613e7e894', '45.238.114.153', 'browser', '2025-12-10 01:15:46', '2025-12-09 17:15:46'),
(29, 1, 1, 'b864d980-9a78-4f7f-a1d7-2809003e2e84', '45.238.114.153', 'postman', '2025-12-10 03:04:35', '2025-12-09 19:04:35'),
(31, 5, 4, '3d43838b-e85e-4877-a793-56996cf491ce', '45.238.114.153', 'browser', '2025-12-10 03:52:04', '2025-12-09 19:52:04'),
(32, 5, 4, 'd090381d-e835-496d-91dc-76102cf8b938', '45.238.114.153', 'postman', '2025-12-10 04:17:17', '2025-12-09 20:17:17'),
(34, 5, 4, 'af13b3dc-10df-4b79-a6c3-e75db948af74', '45.238.114.153', 'postman', '2025-12-10 18:53:31', '2025-12-10 10:53:31'),
(35, 6, 5, 'a9e3e245-6dc7-4c78-ba70-23a5a55668f1', '127.0.0.1', 'registro_publico', '2025-12-10 21:15:36', '2025-12-10 16:15:36'),
(36, 7, 6, 'cdff30a4-fa9a-4b08-8b5b-27f2dbe6ea9c', '45.238.114.153', 'registro_publico', '2025-12-10 21:19:56', '2025-12-10 16:19:56'),
(39, 5, 4, 'a914dd8d-2e1b-4f79-8d24-c7d53333176a', '45.238.114.153', 'postman', '2025-12-10 21:50:34', '2025-12-10 13:50:34'),
(40, 7, 6, '9e518bdc-abd6-48f1-9e20-eafb4f7bfc7d', '45.238.114.153', 'postman', '2025-12-10 23:06:10', '2025-12-10 15:06:10'),
(41, 7, 6, 'c5298226-f115-462f-a7a4-7ddf0e32b97b', '45.238.114.153', 'postman', '2025-12-10 23:39:00', '2025-12-10 15:39:00'),
(46, 7, 6, '90daa815-c015-441c-b2e0-f2f3f4ceda5c', '45.238.114.153', 'postman', '2025-12-11 06:03:34', '2025-12-10 22:03:34'),
(47, 7, 6, 'd61e3594-a762-46d5-841a-3069385740d2', '45.238.114.153', 'browser', '2025-12-11 06:27:18', '2025-12-10 22:27:18'),
(49, 7, 6, '71a90f6f-e27f-4e6e-94f8-ae4a5d3c9076', '45.238.114.153', 'browser', '2025-12-11 17:45:24', '2025-12-11 09:45:24'),
(50, 7, 6, '57857aa6-0c0b-4650-98e3-5f1e09897813', '45.238.114.153', 'postman', '2025-12-11 17:45:48', '2025-12-11 09:45:48'),
(52, 7, 6, '14dde71e-0950-4a8f-89c9-61d560f94b8c', '45.238.114.153', 'browser', '2025-12-11 17:56:01', '2025-12-11 09:56:01'),
(53, 7, 6, 'a2071117-9ed7-41ea-9ce7-d668a958db9d', '45.238.114.153', 'postman', '2025-12-11 18:08:25', '2025-12-11 10:08:25'),
(54, 7, 6, '55961ee1-686d-4699-89c6-cea8c90f4e90', '45.238.114.153', 'postman', '2025-12-11 18:09:07', '2025-12-11 10:09:07'),
(55, 7, 6, 'e003b2c6-a01b-4312-9c03-9010b7c1c56e', '45.238.114.153', 'postman', '2025-12-11 19:24:46', '2025-12-11 11:24:46');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_subgrupos`
--

CREATE TABLE `tb_subgrupos` (
  `id_subgrupo` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_categoria` bigint UNSIGNED NOT NULL,
  `id_grupo` bigint UNSIGNED NOT NULL,
  `nome` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_subgrupos`
--

INSERT INTO `tb_subgrupos` (`id_subgrupo`, `id_empresa`, `id_categoria`, `id_grupo`, `nome`, `descricao`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 6, 1, 1, '40–50Ah Populares', 'Baterias pequenas para carros compactos', 1, '2025-12-08 17:40:11', '2025-12-10 17:22:19'),
(2, 6, 1, 1, '55–60Ah Sedãs', 'Faixa média para sedãs pequenos', 1, '2025-12-08 17:40:11', '2025-12-10 17:22:45'),
(3, 6, 1, 2, '65–70Ah Médios', 'Veículos médios com maior demanda', 1, '2025-12-08 17:40:11', '2025-12-10 17:24:34'),
(4, 6, 4, 4, '75Ah+ Grandes', 'Carros maiores e SUVs leves', 1, '2025-12-08 17:40:11', '2025-12-10 17:25:02'),
(5, 6, 5, 5, 'Selada Popular', 'Livre manutenção', 1, '2025-12-08 17:40:11', '2025-12-10 17:25:38'),
(6, 6, 6, 6, 'Premium 60–70Ah', 'Linha premium', 1, '2025-12-09 16:18:07', '2025-12-10 17:26:30'),
(7, 6, 1, 2, 'Premium 75–90Ah', 'Alta performance', 1, '2025-12-10 17:27:03', '2025-12-10 17:27:03'),
(8, 6, 6, 8, 'Premium 95Ah+', 'Alta capacidade', 1, '2025-12-09 16:31:11', '2025-12-10 17:27:41'),
(9, 6, 6, 8, 'Premium AGM', 'AGM performance', 1, '2025-12-09 16:31:24', '2025-12-10 17:28:13'),
(10, 1, 1, 2, 'Premium Start-Stop', 'Tecnologia EFB', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(11, 6, 1, 3, 'AGM 60–70Ah', 'Start-stop compacto', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(12, 6, 1, 3, 'AGM 75–90Ah', 'Uso mais pesado', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(13, 6, 1, 3, 'EFB 60–70Ah', 'Start-stop', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(14, 6, 1, 3, 'EFB 75–90Ah', 'EFB reforçada', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(15, 6, 1, 3, 'AGM Premium', 'Alta durabilidade', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(16, 6, 1, 4, 'Econômica 45–55Ah', 'Linha custo-benefício', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(17, 6, 1, 4, 'Econômica 60Ah', 'Modelo intermediário', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(18, 6, 1, 4, 'Econômica 65–70Ah', 'Veículos médios', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(19, 6, 1, 4, 'Econômica Selada', 'Livre manutenção', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(20, 6, 1, 4, 'Econômica Compacta', 'Uso leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(21, 6, 1, 5, 'Utilitário 70–90Ah', 'SUVs e vans pequenas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(22, 6, 1, 5, 'Utilitário 100–120Ah', 'Veículos maiores', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(23, 6, 1, 5, 'Utilitário Selada', 'Sem manutenção', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(24, 6, 1, 5, 'Alta CCA', 'Alta partida', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(25, 6, 1, 5, 'Uso Pesado', 'Frotas leves', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(26, 6, 2, 6, 'Convencional 4–5Ah', 'Motos pequenas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(27, 6, 2, 6, 'Convencional 6–7Ah', 'Uso comum', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(28, 6, 2, 6, 'Convencional Selada', 'Livre manutenção', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(29, 6, 2, 6, 'Convencional Econômica', 'Baixo custo', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(30, 6, 2, 6, 'Convencional Premium', 'Alta durabilidade', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(31, 6, 2, 7, 'Gel 4–6Ah', 'Selada gel', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(32, 6, 2, 7, 'AGM 6–8Ah', 'Alta vida útil', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(33, 6, 2, 7, 'VRLA Premium', 'Uso avançado', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(34, 6, 2, 7, 'Moto Scooter', 'Projetada para scooters', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(35, 6, 2, 7, 'Manutenção Zero', 'Totalmente selada', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(36, 6, 2, 8, 'Performance 6–8Ah', 'Alta descarga', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(37, 6, 2, 8, 'Performance 8–10Ah', 'Esportiva', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(38, 6, 2, 8, 'Scooter 10–12Ah', 'Urbanas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(39, 6, 2, 8, 'Off-road Performance', 'Alta vibração', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(40, 6, 2, 8, 'Custom Touring', 'Longa duração', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(41, 6, 2, 9, 'Compacta 3–4Ah', 'Motos pequenas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(42, 6, 2, 9, 'Compacta 4–5Ah', 'Uso leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(43, 6, 2, 9, 'Compacta Econômica', 'Baixo valor', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(44, 6, 2, 9, 'Compacta Selada', 'Livre manutenção', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(45, 6, 2, 9, 'Compacta Reforçada', 'Melhorada', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(46, 6, 2, 10, 'Off-road 8–12Ah', 'Terreno acidentado', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(47, 6, 2, 10, 'Off-road Selada', 'Anti vibração', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(48, 6, 2, 10, 'Off-road Alta CCA', 'Alta partida', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(49, 6, 2, 10, 'Custom Premium', 'Motos customizadas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(50, 6, 2, 10, 'Especial Pro', 'Uso extremo', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(51, 6, 3, 11, '100–120Ah Caminhão', 'Linha leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(52, 6, 3, 11, '130–150Ah Caminhão', 'Linha média', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(53, 6, 3, 11, 'AGM Pesada', 'Selada', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(54, 6, 3, 11, 'Alta CCA Caminhão', 'Partida forte', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(55, 6, 3, 11, 'Frota Profissional', 'Longa duração', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(56, 6, 3, 12, '80–100Ah Van', 'Uso leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(57, 6, 3, 12, '100–120Ah Van', 'Uso médio', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(58, 6, 3, 12, 'VRLA Van', 'Selada', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(59, 6, 3, 12, 'Comercial Van', 'Alta durabilidade', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(60, 6, 3, 12, 'Econômica Van', 'Custo-benefício', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(61, 6, 3, 13, 'Agrícola 120–150Ah', 'Tratores', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(62, 6, 3, 13, 'AGM Agrícola', 'Alta vibração', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(63, 6, 3, 13, 'Industrial 150–200Ah', 'Máquinas pesadas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(64, 6, 3, 13, 'Industrial Reforçada', 'Alta durabilidade', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(65, 6, 3, 13, 'Industrial Selada', 'Livre manutenção', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(66, 6, 3, 14, 'Comercial 100–130Ah', 'Frotas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(67, 6, 3, 14, 'Comercial Selada', 'Baixa manutenção', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(68, 6, 3, 14, 'Comercial Premium', 'Longa vida útil', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(69, 6, 3, 14, 'Comercial Alta CCA', 'Alta partida', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(70, 6, 3, 14, 'Uso Extremo', 'Operação intensa', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(71, 6, 3, 15, 'Selada 120–140Ah', 'Baixa manutenção', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(72, 6, 3, 15, 'Selada 150–180Ah', 'Alta capacidade', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(73, 6, 3, 15, 'VRLA Pesada', 'Uso profissional', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(74, 6, 3, 15, 'Alta CCA Pesada', 'Partida forte', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(75, 6, 3, 15, 'Pesada Premium', 'Alta durabilidade', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(76, 6, 4, 16, 'UPS 7–12Ah', 'Nobreak pequeno', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(77, 6, 4, 16, 'UPS 12–24Ah', 'Uso comercial', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(78, 6, 4, 16, 'UPS VRLA', 'Selada VRLA', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(79, 6, 4, 16, 'UPS Premium', 'Longa duração', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(80, 6, 4, 16, 'UPS Residencial', 'Uso doméstico', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(81, 6, 4, 17, 'Solar 50–100Ah', 'Uso solar leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(82, 6, 4, 17, 'Solar 100–200Ah', 'Sistemas maiores', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(83, 6, 4, 17, 'Solar AGM', 'Alta durabilidade', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(84, 6, 4, 17, 'Solar Gel', 'Livre manutenção', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(85, 6, 4, 17, 'Solar Off-grid', 'Sistemas isolados', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(86, 6, 4, 18, 'Telecom 7–12Ah', 'Torres pequenas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(87, 6, 4, 18, 'Telecom 24–50Ah', 'Centrais médias', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(88, 6, 4, 18, 'Telecom AGM', 'Alta vida útil', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(89, 6, 4, 18, 'Telecom VRLA', 'Selada profissional', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(90, 6, 4, 18, 'Telecom Industrial', 'Uso intenso', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(91, 6, 4, 19, 'VRLA 40–80Ah', 'Estacionária leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(92, 6, 4, 19, 'VRLA 100–150Ah', 'Estacionária média', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(93, 6, 4, 19, 'VRLA Premium', 'Alta durabilidade', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(94, 6, 4, 19, 'VRLA Livre Manutenção', 'Selada', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(95, 6, 4, 19, 'VRLA Industrial', 'Uso contínuo', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(96, 6, 4, 20, 'Gel 20–50Ah', 'Uso leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(97, 6, 4, 20, 'Gel 50–100Ah', 'Uso médio', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(98, 6, 4, 20, 'Gel Selada', 'Totalmente selada', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(99, 6, 4, 20, 'AGM 50–100Ah', 'Uso estacionário', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(100, 6, 4, 20, 'AGM Alta Carga', 'Aplicações intensas', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(101, 6, 5, 21, 'Cabo 35mm', 'Cabo automotivo grosso', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(102, 6, 5, 21, 'Cabo 50mm', 'Cabo reforçado', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(103, 6, 5, 21, 'Cabo Reforçado Pesado', 'Para caminhões', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(104, 6, 5, 21, 'Cabo Moto', 'Cabo leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(105, 6, 5, 21, 'Cabo Universal', 'Multiplos usos', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(106, 6, 5, 22, 'Terminal Automotivo', 'Terminal padrão', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(107, 6, 5, 22, 'Terminal AGM', 'Terminal reforçado', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(108, 6, 5, 22, 'Terminal Moto', 'Terminal pequeno', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(109, 6, 5, 22, 'Terminal Caminhão', 'Terminal pesado', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(110, 6, 5, 22, 'Conector Rápido', 'Fast connect', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(111, 6, 5, 23, 'Carregador 12V', 'Carregador comum', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(112, 6, 5, 23, 'Carregador Inteligente', 'AGM/EFB', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(113, 6, 5, 23, 'Testador CCA', 'Testador profissional', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(114, 6, 5, 23, 'Desulfatador', 'Revitalizador de baterias', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(115, 6, 5, 23, 'Carregador Moto', 'Carregador leve', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(116, 6, 5, 24, 'Caixa Automotiva', 'Caixa universal', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(117, 6, 5, 24, 'Suporte Universal', 'Fixação', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(118, 6, 5, 24, 'Bandeja Caminhão', 'Base reforçada', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(119, 6, 5, 24, 'Caixa Nobreak', 'Uso interno', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(120, 6, 5, 24, 'Proteção Anti Vibração', 'Borrachas e suportes', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(121, 6, 5, 25, 'Kit Terminais', 'Kit completo', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(122, 6, 5, 25, 'Adaptador Moto', 'Para terminais pequenos', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(123, 6, 5, 25, 'Kit Instalação Universal', 'Pronto para instalar', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(124, 6, 5, 25, 'Kit para Nobreak', 'Conexões especiais', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13'),
(125, 6, 5, 25, 'Fusíveis e Protetores', 'Segurança elétrica', 1, '2025-12-10 17:32:13', '2025-12-10 17:32:13');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_sys_sessoes`
--

CREATE TABLE `tb_sys_sessoes` (
  `id_sessao` bigint UNSIGNED NOT NULL,
  `id_sys_usuario` bigint UNSIGNED NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `ip` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `device` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `data_expiracao` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_sys_sessoes`
--

INSERT INTO `tb_sys_sessoes` (`id_sessao`, `id_sys_usuario`, `token`, `ip`, `device`, `data_expiracao`, `created_at`) VALUES
(1, 1, '6fc82bd5-553b-4659-a0b1-c91b3068be91', '127.0.0.1', 'desconhecido', '2025-12-08 22:36:13', '2025-12-08 20:36:13'),
(2, 6, '335b37a0-7c82-487a-8c76-dbe929342fbf', '127.0.0.1', 'desconhecido', '2025-12-09 01:24:56', '2025-12-08 20:24:56'),
(3, 6, 'a218f83f-cacf-4c9d-a398-0bf249551fbf', '45.238.114.153', 'desconhecido', '2025-12-09 01:32:14', '2025-12-08 20:32:14'),
(4, 6, '23d549ea-5ad0-40ed-aadb-92f6ac1619d4', '45.238.114.153', 'desconhecido', '2025-12-09 04:22:16', '2025-12-08 23:22:16'),
(5, 6, '2de35a93-bdb5-4fdb-b55b-9fc255ccd5c0', '45.238.114.153', 'desconhecido', '2025-12-09 04:32:37', '2025-12-08 23:32:37'),
(6, 6, '5a03106e-4b99-4d70-b795-0646264c33d1', '45.238.114.153', 'desconhecido', '2025-12-09 04:46:02', '2025-12-08 23:46:02'),
(7, 6, '0ac10440-958d-4105-af33-a2636784bc43', '45.238.114.153', 'desconhecido', '2025-12-09 05:02:22', '2025-12-09 00:02:22'),
(8, 6, '2c8d9b68-bd38-4137-bddd-c40ed0f24a38', '45.238.114.153', 'desconhecido', '2025-12-09 05:12:14', '2025-12-09 00:12:14');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_sys_usuarios`
--

CREATE TABLE `tb_sys_usuarios` (
  `id_sys_usuario` bigint UNSIGNED NOT NULL,
  `nome` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `senha` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `perfil` enum('super_admin','financeiro','suporte') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'super_admin',
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_sys_usuarios`
--

INSERT INTO `tb_sys_usuarios` (`id_sys_usuario`, `nome`, `email`, `senha`, `perfil`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 'Administrador Geral', 'admin@saas.com', '$2y$12$uDtTMfElr1W29QF.b2gbdedrmIylg0L/arbLoUOnb.gfNLjTEaLJi', 'super_admin', 0, '2025-12-08 20:33:57', '2025-12-08 20:25:49'),
(4, 'Ronaldo SysAdmin', 'ronaldo@saas.com', 'HASHED_SENHA_AQUI', 'super_admin', 1, '2025-12-08 17:39:41', '2025-12-08 17:39:41'),
(5, 'Carla Financeiro', 'financeiro@saas.com', 'HASHED_SENHA_AQUI', 'financeiro', 1, '2025-12-08 17:39:41', '2025-12-08 17:39:41'),
(6, 'Ronaldo de Paula', 'ronaldo@mslz.com.br', '$2y$12$QxqPpUOb5qxsG5TZVBoDkOGJyASSormBUXftKL2Fprj99NEqP0BnS', 'super_admin', 1, '2025-12-08 20:24:35', '2025-12-08 20:24:35');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_usuarios`
--

CREATE TABLE `tb_usuarios` (
  `id_usuario` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `nome` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_general_ci NOT NULL,
  `senha` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `perfil` enum('owner','admin','vendedor','tecnico') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'vendedor',
  `ativo` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_usuarios`
--

INSERT INTO `tb_usuarios` (`id_usuario`, `id_empresa`, `nome`, `email`, `senha`, `telefone`, `perfil`, `ativo`, `created_at`, `updated_at`) VALUES
(1, 1, 'João Atendente', 'joao@bfbaterias.com', '$2y$12$9gbfhhbE.D9/PMS0W/5creXZrE.NY764Nn74pUdAWVeAMGnc642de', '(85)91111-1111', 'admin', 1, '2025-12-08 17:41:57', '2025-12-09 19:17:25'),
(2, 1, 'Marcos Supervisor', 'marcos@bfbaterias.com', 'HASH123', '(85)92222-2222', 'admin', 1, '2025-12-08 17:41:57', '2025-12-08 17:41:57'),
(3, 2, 'Letícia Vendas', 'leticia@powermax.com', 'HASH123', '(85)93333-3333', 'vendedor', 1, '2025-12-08 17:41:57', '2025-12-08 17:41:57'),
(4, 3, 'Paulo Técnico', 'paulo@eletriccenter.com', 'HASH123', '(85)94444-4444', 'tecnico', 1, '2025-12-08 17:41:57', '2025-12-08 17:41:57'),
(5, 4, 'João Administrador', 'joao@bateriasfortaleza.com', '$2y$12$9gbfhhbE.D9/PMS0W/5creXZrE.NY764Nn74pUdAWVeAMGnc642de', NULL, 'admin', 1, '2025-12-08 20:57:08', '2025-12-09 03:42:16'),
(6, 5, 'João Administrador', 'joao@bb.com', '$2y$12$8boBSbGhSGfDhAFS9jf4ZeFWgeb4fkdkjH1kej3MwUJIpC3pzZsHK', NULL, 'owner', 1, '2025-12-10 16:15:35', '2025-12-10 16:15:35'),
(7, 6, 'Antonio Ronaldo de Paula Nascimento', 'ronaldodepaulasurf@yahoo.com.br', '$2y$12$6AjlxqvDs8jmJjjdvHrBoOvE3WG3tS1ts9F.2x.6mPw4qbW.9D5Ku', NULL, 'owner', 1, '2025-12-10 16:19:56', '2025-12-11 22:24:02');

-- --------------------------------------------------------

--
-- Estrutura para tabela `tb_veiculos`
--

CREATE TABLE `tb_veiculos` (
  `id_veiculo` bigint UNSIGNED NOT NULL,
  `id_empresa` bigint UNSIGNED NOT NULL,
  `id_cliente` bigint UNSIGNED NOT NULL,
  `placa` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `modelo` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `marca` varchar(120) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ano` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `tb_veiculos`
--

INSERT INTO `tb_veiculos` (`id_veiculo`, `id_empresa`, `id_cliente`, `placa`, `modelo`, `marca`, `ano`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'ABC1234', 'Corolla', 'Toyota', 2018, '2025-12-08 17:40:30', '2025-12-08 17:40:30'),
(2, 1, 2, 'DEF5678', 'Onix', 'Chevrolet', 2020, '2025-12-08 17:40:30', '2025-12-08 17:40:30'),
(3, 2, 3, 'GHI9012', 'HB20', 'Hyundai', 2019, '2025-12-08 17:40:30', '2025-12-08 17:40:30'),
(4, 3, 4, 'JKL3456', 'Uno', 'Fiat', 2010, '2025-12-08 17:40:30', '2025-12-08 17:40:30'),
(5, 4, 5, 'ABC1D23', 'Fiat Uno', NULL, 2012, '2025-12-09 13:21:07', '2025-12-09 13:21:07'),
(7, 4, 5, 'HYD8322', 'FIESTA ROCAN SEDAN', NULL, 2013, '2025-12-09 14:07:07', '2025-12-09 14:07:07'),
(8, 6, 7, 'JEK9J11', 'FIESTA', NULL, 2013, '2025-12-11 01:28:35', '2025-12-11 01:28:35'),
(9, 6, 7, 'HYD8322', 'FIESTA', NULL, 2007, '2025-12-11 01:29:02', '2025-12-11 01:29:02'),
(10, 6, 7, 'RDM1A23', 'Strada Working', 'Fiat', 2018, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(11, 6, 7, 'QWE8F52', 'Hilux SRV', 'Toyota', 2021, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(12, 6, 8, 'ABC2D19', 'Civic EX', 'Honda', 2017, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(13, 6, 8, 'PLM9E44', 'HR-V Touring', 'Honda', 2022, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(14, 6, 9, 'GHT3F22', 'Corolla XEi', 'Toyota', 2020, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(15, 6, 10, 'JKS4A88', 'HB20 Comfort', 'Hyundai', 2019, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(16, 6, 10, 'KLP5U11', 'Creta Pulse', 'Hyundai', 2023, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(17, 6, 11, 'ZXE1H55', 'Onix LTZ', 'Chevrolet', 2020, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(18, 6, 12, 'FDE5J23', 'Compass Longitude', 'Jeep', 2022, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(19, 6, 12, 'TRW2K72', 'Renegade Sport', 'Jeep', 2019, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(20, 6, 13, 'OPQ3X41', 'Golf TSI', 'Volkswagen', 2016, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(21, 6, 14, 'UYT8V77', 'EcoSport SE', 'Ford', 2018, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(22, 6, 15, 'BVC9C21', 'Duster Iconic', 'Renault', 2021, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(23, 6, 15, 'HJK4M11', 'Kwid Zen', 'Renault', 2020, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(24, 6, 16, 'NMF2L09', 'Fiesta Hatch', 'Ford', 2015, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(25, 6, 17, 'POI3A98', 'Cronos Drive', 'Fiat', 2023, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(26, 6, 17, 'BNM1T45', 'Toro Volcano', 'Fiat', 2020, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(27, 6, 18, 'WQE7S31', 'T-Cross Highline', 'Volkswagen', 2021, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(28, 6, 19, 'LKJ8G90', 'Corolla Cross', 'Toyota', 2023, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(29, 6, 20, 'ASD4T22', 'Celta Life', 'Chevrolet', 2012, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(30, 6, 20, 'RTY6H12', 'Montana LS', 'Chevrolet', 2018, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(31, 6, 21, 'GHJ3I66', 'Fusion SEL', 'Ford', 2014, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(32, 6, 22, 'QAZ7E99', 'Creta N Line', 'Hyundai', 2024, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(33, 6, 23, 'EDC9S87', 'Tracker Premier', 'Chevrolet', 2021, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(34, 6, 23, 'WSX3D52', 'Spin LT', 'Chevrolet', 2017, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(35, 6, 24, 'RFV6C41', 'Logan Authentique', 'Renault', 2018, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(36, 6, 25, 'TGB4B20', 'S10 High Country', 'Chevrolet', 2022, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(37, 6, 26, 'YHN8F65', 'Civic Touring', 'Honda', 2022, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(38, 6, 26, 'UJM2H14', 'WR-V EX', 'Honda', 2020, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(39, 6, 27, 'IKM5A31', 'Polo Highline', 'Volkswagen', 2019, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(40, 6, 28, 'OLP1V50', 'Virtus TSI', 'Volkswagen', 2023, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(41, 6, 29, 'AGH4W10', 'C4 Cactus Feel', 'Citroën', 2020, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(42, 6, 30, 'BJI2U77', 'Ranger XLS', 'Ford', 2021, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(43, 6, 31, 'CDK9A22', 'Nivus Comfortline', 'Volkswagen', 2022, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(44, 6, 31, 'PLQ7E88', 'Ka SE', 'Ford', 2018, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(45, 6, 32, 'DER3W10', 'Argo Trekking', 'Fiat', 2021, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(46, 6, 33, 'FRT4H55', 'Stepway Iconic', 'Renault', 2021, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(47, 6, 34, 'GPO7T81', 'Strada Volcano', 'Fiat', 2023, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(48, 6, 35, 'HQA6A70', 'Onix Plus LT', 'Chevrolet', 2020, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(49, 6, 36, 'JWS9K30', 'Corolla Altis', 'Toyota', 2019, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(50, 6, 37, 'KDT1C92', 'Renegade Trailhawk', 'Jeep', 2022, '2025-12-11 10:57:22', '2025-12-11 10:57:22'),
(51, 6, 37, 'LMR4F25', 'Compass Limited', 'Jeep', 2021, '2025-12-11 10:57:22', '2025-12-11 10:57:22');

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_emp_despesas_mensal`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_emp_despesas_mensal` (
`id_empresa` bigint unsigned
,`mes` varchar(7)
,`total_despesas` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_emp_estoque_analitico`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_emp_estoque_analitico` (
`id_empresa` bigint unsigned
,`id_bateria` bigint unsigned
,`codigo` varchar(50)
,`modelo` varchar(150)
,`amperagem` int
,`quantidade_atual` int
,`valor_estoque_custo` decimal(20,2)
,`valor_estoque_venda` decimal(20,2)
,`giro_3_meses` decimal(10,2)
,`cobertura_dias` int
,`markup` decimal(10,2)
,`preco_venda` decimal(10,2)
,`preco_custo` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_emp_indicadores_gerais`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_emp_indicadores_gerais` (
`id_empresa` bigint unsigned
,`razao_social` varchar(200)
,`nome_fantasia` varchar(200)
,`total_clientes` bigint
,`total_veiculos` bigint
,`total_atendimentos` bigint
,`atendimentos_concluidos` bigint
,`valor_total_recebido` decimal(32,2)
,`valor_total_pendente` decimal(32,2)
,`valor_contas_pagar_pago` decimal(32,2)
,`valor_contas_pagar_pendente` decimal(32,2)
,`total_itens_estoque` decimal(32,0)
,`created_at` timestamp
,`data_consulta` datetime
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_emp_lucro_mensal`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_emp_lucro_mensal` (
`id_empresa` bigint unsigned
,`mes` varchar(7)
,`lucro` decimal(33,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_emp_produtos_mais_vendidos`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_emp_produtos_mais_vendidos` (
`id_empresa` bigint unsigned
,`id_bateria` bigint unsigned
,`modelo` varchar(150)
,`amperagem` int
,`total_vendido` decimal(32,0)
,`faturamento` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_emp_vendas_mensal`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_emp_vendas_mensal` (
`id_empresa` bigint unsigned
,`mes` varchar(7)
,`total_vendas` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_sys_churn_rate`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_sys_churn_rate` (
`mes` varchar(7)
,`empresas_canceladas` bigint
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_sys_crescimento_plataforma`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_sys_crescimento_plataforma` (
`mes` varchar(7)
,`novas_empresas` bigint
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_sys_empresas_ativas_inativas`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_sys_empresas_ativas_inativas` (
`empresas_ativas` bigint
,`empresas_inadimplentes` bigint
,`empresas_suspensas` bigint
,`empresas_trial` bigint
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_sys_mrr`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_sys_mrr` (
`nome_plano` varchar(100)
,`total_assinaturas` bigint
,`mrr` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_bi_sys_receita_mensal`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_bi_sys_receita_mensal` (
`mes` varchar(7)
,`receita_total` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_atendimentos_analit`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_atendimentos_analit` (
`id_empresa` bigint unsigned
,`id_atendimento` bigint unsigned
,`cliente` varchar(120)
,`veiculo` varchar(10)
,`bateria` varchar(150)
,`quantidade` int
,`valor_unitario` decimal(10,2)
,`valor_total` decimal(10,2)
,`data_atendimento` datetime
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_atendimentos_sint`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_atendimentos_sint` (
`id_empresa` bigint unsigned
,`id_atendimento` bigint unsigned
,`cliente` varchar(120)
,`tecnico` varchar(120)
,`data_atendimento` datetime
,`status` enum('aberto','concluido','cancelado')
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_clientes`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_clientes` (
`id_empresa` bigint unsigned
,`id_cliente` bigint unsigned
,`nome` varchar(120)
,`telefone` varchar(20)
,`email` varchar(150)
,`cidade` varchar(120)
,`estado` char(2)
,`created_at` timestamp
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_contas_pagar_analit`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_contas_pagar_analit` (
`id_empresa` bigint unsigned
,`id_conta_pagar` bigint unsigned
,`categoria` varchar(150)
,`grupo` varchar(150)
,`subgrupo` varchar(150)
,`descricao` varchar(255)
,`valor` decimal(10,2)
,`data_vencimento` date
,`data_pagamento` date
,`status` enum('pendente','pago','cancelado')
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_contas_pagar_sint`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_contas_pagar_sint` (
`id_empresa` bigint unsigned
,`id_conta_pagar` bigint unsigned
,`descricao` varchar(255)
,`valor` decimal(10,2)
,`data_vencimento` date
,`status` enum('pendente','pago','cancelado')
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_contas_receber_analit`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_contas_receber_analit` (
`id_empresa` bigint unsigned
,`id_conta_receber` bigint unsigned
,`cliente` varchar(120)
,`valor` decimal(10,2)
,`data_vencimento` date
,`data_recebimento` date
,`status` enum('pendente','recebido','cancelado')
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_contas_receber_sint`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_contas_receber_sint` (
`id_empresa` bigint unsigned
,`id_conta_receber` bigint unsigned
,`valor` decimal(10,2)
,`data_vencimento` date
,`status` enum('pendente','recebido','cancelado')
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_dashboard`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_dashboard` (
`id_empresa` bigint unsigned
,`total_clientes` bigint
,`total_atendimentos` bigint
,`receber_pendentes` decimal(32,2)
,`pagar_pendentes` decimal(32,2)
,`total_receita` decimal(32,2)
,`total_despesas` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_despesas_mes`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_despesas_mes` (
`id_empresa` bigint unsigned
,`mes` varchar(7)
,`total_despesas` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_estoque`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_estoque` (
`id_empresa` bigint unsigned
,`codigo` varchar(50)
,`modelo` varchar(150)
,`amperagem` int
,`quantidade_atual` int
,`preco_venda` decimal(10,2)
,`preco_custo` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_faturamento_mensal`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_faturamento_mensal` (
`id_empresa` bigint unsigned
,`mes` varchar(7)
,`receita` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_fluxo_caixa`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_fluxo_caixa` (
`id_empresa` bigint unsigned
,`tipo` enum('entrada','saida')
,`total` decimal(32,2)
,`dia` date
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_mov_estoque`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_mov_estoque` (
`id_empresa` bigint unsigned
,`id_movimentacao` bigint unsigned
,`codigo` varchar(50)
,`modelo` varchar(150)
,`tipo` enum('entrada','saida')
,`origem` enum('compra','venda','garantia','ajuste')
,`quantidade` int
,`valor_unitario` decimal(10,2)
,`data_movimento` timestamp
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_emp_top_produtos`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_emp_top_produtos` (
`id_empresa` bigint unsigned
,`modelo` varchar(150)
,`total_vendido` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_sys_assinaturas`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_sys_assinaturas` (
`id_empresa` bigint unsigned
,`nome_fantasia` varchar(200)
,`id_assinatura` bigint unsigned
,`nome_plano` varchar(100)
,`status` enum('ativa','em_atraso','suspensa','cancelada')
,`em_trial` tinyint(1)
,`data_inicio` date
,`data_fim` date
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_sys_dashboard`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_sys_dashboard` (
`total_empresas` bigint
,`empresas_ativas` bigint
,`empresas_inadimplentes` bigint
,`empresas_trial` bigint
,`receita_total` decimal(32,2)
,`receita_mes_atual` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_sys_empresas_inadimplentes`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_sys_empresas_inadimplentes` (
`id_empresa` bigint unsigned
,`nome_fantasia` varchar(200)
,`id_cobranca` bigint unsigned
,`valor_cobranca` decimal(10,2)
,`data_vencimento` date
,`status` enum('pendente','pago','cancelado','vencido')
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_sys_empresas_status`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_sys_empresas_status` (
`id_empresa` bigint unsigned
,`razao_social` varchar(200)
,`nome_fantasia` varchar(200)
,`cnpj` varchar(18)
,`email_contato` varchar(150)
,`telefone` varchar(20)
,`status_conta` enum('trial','ativa','inadimplente','suspensa','cancelada')
,`data_cadastro` timestamp
,`id_plano` bigint unsigned
,`nome_plano` varchar(100)
,`valor_mensal` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para view `vw_sys_faturamento_mensal`
-- (Veja abaixo para a visão atual)
--
CREATE TABLE `vw_sys_faturamento_mensal` (
`mes` varchar(7)
,`total_receita` decimal(32,2)
);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Índices de tabela `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Índices de tabela `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Índices de tabela `sys_usuarios`
--
ALTER TABLE `sys_usuarios`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `tb_assinaturas_empresa`
--
ALTER TABLE `tb_assinaturas_empresa`
  ADD PRIMARY KEY (`id_assinatura`),
  ADD KEY `fk_assinatura_empresa` (`id_empresa`),
  ADD KEY `fk_assinatura_plano` (`id_plano`);

--
-- Índices de tabela `tb_atendimentos`
--
ALTER TABLE `tb_atendimentos`
  ADD PRIMARY KEY (`id_atendimento`),
  ADD KEY `fk_atendimentos_empresa` (`id_empresa`),
  ADD KEY `fk_atendimentos_usuario` (`id_usuario`),
  ADD KEY `fk_atendimentos_cliente` (`id_cliente`),
  ADD KEY `fk_atendimentos_veiculo` (`id_veiculo`);

--
-- Índices de tabela `tb_baterias`
--
ALTER TABLE `tb_baterias`
  ADD PRIMARY KEY (`id_bateria`),
  ADD UNIQUE KEY `uk_baterias_codigo_empresa` (`codigo`,`id_empresa`),
  ADD KEY `fk_baterias_empresa` (`id_empresa`),
  ADD KEY `fk_baterias_categoria` (`id_categoria`),
  ADD KEY `fk_baterias_grupo` (`id_grupo`),
  ADD KEY `fk_baterias_subgrupo` (`id_subgrupo`);

--
-- Índices de tabela `tb_categorias`
--
ALTER TABLE `tb_categorias`
  ADD PRIMARY KEY (`id_categoria`),
  ADD KEY `fk_categorias_empresa` (`id_empresa`);

--
-- Índices de tabela `tb_clientes`
--
ALTER TABLE `tb_clientes`
  ADD PRIMARY KEY (`id_cliente`),
  ADD KEY `fk_clientes_empresa` (`id_empresa`);

--
-- Índices de tabela `tb_cobrancas_saas`
--
ALTER TABLE `tb_cobrancas_saas`
  ADD PRIMARY KEY (`id_cobranca`),
  ADD KEY `fk_cobranca_empresa` (`id_empresa`),
  ADD KEY `fk_cobranca_assinatura` (`id_assinatura`);

--
-- Índices de tabela `tb_contas_pagar`
--
ALTER TABLE `tb_contas_pagar`
  ADD PRIMARY KEY (`id_conta_pagar`),
  ADD KEY `fk_cp_empresa` (`id_empresa`),
  ADD KEY `fk_cp_categoria` (`id_categoria`),
  ADD KEY `fk_cp_grupo` (`id_grupo`),
  ADD KEY `fk_cp_subgrupo` (`id_subgrupo`),
  ADD KEY `fk_cp_finalizadora` (`id_finalizadora`);

--
-- Índices de tabela `tb_contas_receber`
--
ALTER TABLE `tb_contas_receber`
  ADD PRIMARY KEY (`id_conta_receber`),
  ADD KEY `fk_cr_empresa` (`id_empresa`),
  ADD KEY `fk_cr_atendimento` (`id_atendimento`),
  ADD KEY `fk_cr_cliente` (`id_cliente`),
  ADD KEY `fk_cr_finalizadora` (`id_finalizadora`);

--
-- Índices de tabela `tb_empresas`
--
ALTER TABLE `tb_empresas`
  ADD PRIMARY KEY (`id_empresa`),
  ADD UNIQUE KEY `uk_tb_empresas_cnpj` (`cnpj`),
  ADD UNIQUE KEY `uk_tb_empresas_email` (`email_contato`);

--
-- Índices de tabela `tb_estoque`
--
ALTER TABLE `tb_estoque`
  ADD PRIMARY KEY (`id_estoque`),
  ADD UNIQUE KEY `uk_estoque_bateria_empresa` (`id_bateria`,`id_empresa`),
  ADD KEY `fk_estoque_empresa` (`id_empresa`);

--
-- Índices de tabela `tb_finalizadoras`
--
ALTER TABLE `tb_finalizadoras`
  ADD PRIMARY KEY (`id_finalizadora`),
  ADD KEY `fk_finalizadoras_empresa` (`id_empresa`);

--
-- Índices de tabela `tb_fluxo_caixa`
--
ALTER TABLE `tb_fluxo_caixa`
  ADD PRIMARY KEY (`id_fluxo`),
  ADD KEY `fk_fluxo_empresa` (`id_empresa`),
  ADD KEY `fk_fluxo_finalizadora` (`id_finalizadora`);

--
-- Índices de tabela `tb_grupos`
--
ALTER TABLE `tb_grupos`
  ADD PRIMARY KEY (`id_grupo`),
  ADD KEY `fk_grupos_empresa` (`id_empresa`),
  ADD KEY `fk_grupos_categoria` (`id_categoria`);

--
-- Índices de tabela `tb_historico_licenca`
--
ALTER TABLE `tb_historico_licenca`
  ADD PRIMARY KEY (`id_historico`),
  ADD KEY `fk_histlic_empresa` (`id_empresa`),
  ADD KEY `fk_histlic_assinatura` (`id_assinatura`),
  ADD KEY `fk_histlic_sysuser` (`alterado_por_sys_usuario`);

--
-- Índices de tabela `tb_itens_atendimento`
--
ALTER TABLE `tb_itens_atendimento`
  ADD PRIMARY KEY (`id_item`),
  ADD KEY `fk_itensat_empresa` (`id_empresa`),
  ADD KEY `fk_itensat_atendimento` (`id_atendimento`),
  ADD KEY `fk_itensat_bateria` (`id_bateria`);

--
-- Índices de tabela `tb_log_acoes`
--
ALTER TABLE `tb_log_acoes`
  ADD PRIMARY KEY (`id_log`),
  ADD KEY `fk_log_empresa` (`id_empresa`),
  ADD KEY `fk_log_usuario` (`id_usuario`);

--
-- Índices de tabela `tb_movimentacao_estoque`
--
ALTER TABLE `tb_movimentacao_estoque`
  ADD PRIMARY KEY (`id_movimentacao`),
  ADD KEY `fk_movestoque_empresa` (`id_empresa`),
  ADD KEY `fk_movestoque_bateria` (`id_bateria`),
  ADD KEY `fk_movestoque_usuario` (`id_usuario`);

--
-- Índices de tabela `tb_pagamentos_atendimento`
--
ALTER TABLE `tb_pagamentos_atendimento`
  ADD PRIMARY KEY (`id_pagamento`),
  ADD KEY `id_empresa` (`id_empresa`),
  ADD KEY `id_atendimento` (`id_atendimento`),
  ADD KEY `id_finalizadora` (`id_finalizadora`);

--
-- Índices de tabela `tb_pagamentos_saas`
--
ALTER TABLE `tb_pagamentos_saas`
  ADD PRIMARY KEY (`id_pagamento`),
  ADD KEY `fk_pagamento_cobranca` (`id_cobranca`),
  ADD KEY `fk_pagamento_empresa` (`id_empresa`);

--
-- Índices de tabela `tb_planos`
--
ALTER TABLE `tb_planos`
  ADD PRIMARY KEY (`id_plano`);

--
-- Índices de tabela `tb_recuperacao_senha`
--
ALTER TABLE `tb_recuperacao_senha`
  ADD PRIMARY KEY (`id_recuperacao`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_token` (`token`),
  ADD KEY `idx_tipo_usuario` (`tipo_usuario`,`id_usuario`);

--
-- Índices de tabela `tb_sessoes`
--
ALTER TABLE `tb_sessoes`
  ADD PRIMARY KEY (`id_sessao`),
  ADD UNIQUE KEY `uk_sessoes_token` (`token`),
  ADD KEY `fk_sessoes_usuario` (`id_usuario`),
  ADD KEY `fk_sessoes_empresa` (`id_empresa`);

--
-- Índices de tabela `tb_subgrupos`
--
ALTER TABLE `tb_subgrupos`
  ADD PRIMARY KEY (`id_subgrupo`),
  ADD KEY `fk_subgrupos_empresa` (`id_empresa`),
  ADD KEY `fk_subgrupos_categoria` (`id_categoria`),
  ADD KEY `fk_subgrupos_grupo` (`id_grupo`);

--
-- Índices de tabela `tb_sys_sessoes`
--
ALTER TABLE `tb_sys_sessoes`
  ADD PRIMARY KEY (`id_sessao`),
  ADD UNIQUE KEY `uq_sys_token` (`token`),
  ADD KEY `id_sys_usuario` (`id_sys_usuario`);

--
-- Índices de tabela `tb_sys_usuarios`
--
ALTER TABLE `tb_sys_usuarios`
  ADD PRIMARY KEY (`id_sys_usuario`),
  ADD UNIQUE KEY `uk_tb_sys_usuarios_email` (`email`);

--
-- Índices de tabela `tb_usuarios`
--
ALTER TABLE `tb_usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `uk_usuarios_email_empresa` (`email`,`id_empresa`),
  ADD KEY `fk_usuarios_empresa` (`id_empresa`);

--
-- Índices de tabela `tb_veiculos`
--
ALTER TABLE `tb_veiculos`
  ADD PRIMARY KEY (`id_veiculo`),
  ADD UNIQUE KEY `uk_veiculos_placa_empresa` (`placa`,`id_empresa`),
  ADD KEY `fk_veiculos_empresa` (`id_empresa`),
  ADD KEY `fk_veiculos_cliente` (`id_cliente`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `sys_usuarios`
--
ALTER TABLE `sys_usuarios`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tb_assinaturas_empresa`
--
ALTER TABLE `tb_assinaturas_empresa`
  MODIFY `id_assinatura` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `tb_atendimentos`
--
ALTER TABLE `tb_atendimentos`
  MODIFY `id_atendimento` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de tabela `tb_baterias`
--
ALTER TABLE `tb_baterias`
  MODIFY `id_bateria` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT de tabela `tb_categorias`
--
ALTER TABLE `tb_categorias`
  MODIFY `id_categoria` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de tabela `tb_clientes`
--
ALTER TABLE `tb_clientes`
  MODIFY `id_cliente` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT de tabela `tb_cobrancas_saas`
--
ALTER TABLE `tb_cobrancas_saas`
  MODIFY `id_cobranca` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `tb_contas_pagar`
--
ALTER TABLE `tb_contas_pagar`
  MODIFY `id_conta_pagar` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `tb_contas_receber`
--
ALTER TABLE `tb_contas_receber`
  MODIFY `id_conta_receber` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `tb_empresas`
--
ALTER TABLE `tb_empresas`
  MODIFY `id_empresa` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `tb_estoque`
--
ALTER TABLE `tb_estoque`
  MODIFY `id_estoque` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de tabela `tb_finalizadoras`
--
ALTER TABLE `tb_finalizadoras`
  MODIFY `id_finalizadora` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de tabela `tb_fluxo_caixa`
--
ALTER TABLE `tb_fluxo_caixa`
  MODIFY `id_fluxo` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de tabela `tb_grupos`
--
ALTER TABLE `tb_grupos`
  MODIFY `id_grupo` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de tabela `tb_historico_licenca`
--
ALTER TABLE `tb_historico_licenca`
  MODIFY `id_historico` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `tb_itens_atendimento`
--
ALTER TABLE `tb_itens_atendimento`
  MODIFY `id_item` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de tabela `tb_log_acoes`
--
ALTER TABLE `tb_log_acoes`
  MODIFY `id_log` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tb_movimentacao_estoque`
--
ALTER TABLE `tb_movimentacao_estoque`
  MODIFY `id_movimentacao` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT de tabela `tb_pagamentos_atendimento`
--
ALTER TABLE `tb_pagamentos_atendimento`
  MODIFY `id_pagamento` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `tb_pagamentos_saas`
--
ALTER TABLE `tb_pagamentos_saas`
  MODIFY `id_pagamento` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `tb_planos`
--
ALTER TABLE `tb_planos`
  MODIFY `id_plano` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `tb_recuperacao_senha`
--
ALTER TABLE `tb_recuperacao_senha`
  MODIFY `id_recuperacao` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de tabela `tb_sessoes`
--
ALTER TABLE `tb_sessoes`
  MODIFY `id_sessao` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT de tabela `tb_subgrupos`
--
ALTER TABLE `tb_subgrupos`
  MODIFY `id_subgrupo` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=126;

--
-- AUTO_INCREMENT de tabela `tb_sys_sessoes`
--
ALTER TABLE `tb_sys_sessoes`
  MODIFY `id_sessao` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de tabela `tb_sys_usuarios`
--
ALTER TABLE `tb_sys_usuarios`
  MODIFY `id_sys_usuario` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `tb_usuarios`
--
ALTER TABLE `tb_usuarios`
  MODIFY `id_usuario` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `tb_veiculos`
--
ALTER TABLE `tb_veiculos`
  MODIFY `id_veiculo` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_emp_despesas_mensal`
--
DROP TABLE IF EXISTS `vw_bi_emp_despesas_mensal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_emp_despesas_mensal`  AS SELECT `tb_contas_pagar`.`id_empresa` AS `id_empresa`, date_format(`tb_contas_pagar`.`data_vencimento`,'%Y-%m') AS `mes`, sum(`tb_contas_pagar`.`valor`) AS `total_despesas` FROM `tb_contas_pagar` GROUP BY `tb_contas_pagar`.`id_empresa`, date_format(`tb_contas_pagar`.`data_vencimento`,'%Y-%m') ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_emp_estoque_analitico`
--
DROP TABLE IF EXISTS `vw_bi_emp_estoque_analitico`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_emp_estoque_analitico`  AS SELECT `e`.`id_empresa` AS `id_empresa`, `b`.`id_bateria` AS `id_bateria`, `b`.`codigo` AS `codigo`, `b`.`modelo` AS `modelo`, `b`.`amperagem` AS `amperagem`, `e`.`quantidade_atual` AS `quantidade_atual`, (`e`.`quantidade_atual` * `b`.`preco_custo`) AS `valor_estoque_custo`, (`e`.`quantidade_atual` * `b`.`preco_venda`) AS `valor_estoque_venda`, `FN_ESTOQUE_GIRO_NEW`(`e`.`id_empresa`,`b`.`id_bateria`,3) AS `giro_3_meses`, `FN_ESTOQUE_COBERTURA_NEW`(`e`.`id_empresa`,`b`.`id_bateria`) AS `cobertura_dias`, `FN_MARKUP_NEW`(`e`.`id_empresa`,`b`.`id_bateria`) AS `markup`, `b`.`preco_venda` AS `preco_venda`, `b`.`preco_custo` AS `preco_custo` FROM (`tb_estoque` `e` join `tb_baterias` `b` on((`b`.`id_bateria` = `e`.`id_bateria`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_emp_indicadores_gerais`
--
DROP TABLE IF EXISTS `vw_bi_emp_indicadores_gerais`;

CREATE ALGORITHM=UNDEFINED DEFINER=`anto4524_root`@`%` SQL SECURITY DEFINER VIEW `vw_bi_emp_indicadores_gerais`  AS SELECT `e`.`id_empresa` AS `id_empresa`, any_value(`e`.`razao_social`) AS `razao_social`, any_value(`e`.`nome_fantasia`) AS `nome_fantasia`, count(distinct `c`.`id_cliente`) AS `total_clientes`, count(distinct `v`.`id_veiculo`) AS `total_veiculos`, count(distinct `a`.`id_atendimento`) AS `total_atendimentos`, count(distinct (case when (`a`.`status` = 'concluido') then `a`.`id_atendimento` end)) AS `atendimentos_concluidos`, coalesce(sum((case when (`cr`.`status` = 'recebido') then `cr`.`valor` else 0 end)),0) AS `valor_total_recebido`, coalesce(sum((case when (`cr`.`status` = 'pendente') then `cr`.`valor` else 0 end)),0) AS `valor_total_pendente`, coalesce(sum((case when (`cp`.`status` = 'pago') then `cp`.`valor` else 0 end)),0) AS `valor_contas_pagar_pago`, coalesce(sum((case when (`cp`.`status` = 'pendente') then `cp`.`valor` else 0 end)),0) AS `valor_contas_pagar_pendente`, coalesce(sum(`est`.`quantidade_atual`),0) AS `total_itens_estoque`, any_value(`e`.`created_at`) AS `created_at`, now() AS `data_consulta` FROM ((((((`tb_empresas` `e` left join `tb_clientes` `c` on((`e`.`id_empresa` = `c`.`id_empresa`))) left join `tb_veiculos` `v` on((`e`.`id_empresa` = `v`.`id_empresa`))) left join `tb_atendimentos` `a` on((`e`.`id_empresa` = `a`.`id_empresa`))) left join `tb_contas_receber` `cr` on((`e`.`id_empresa` = `cr`.`id_empresa`))) left join `tb_contas_pagar` `cp` on((`e`.`id_empresa` = `cp`.`id_empresa`))) left join `tb_estoque` `est` on((`e`.`id_empresa` = `est`.`id_empresa`))) GROUP BY `e`.`id_empresa` ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_emp_lucro_mensal`
--
DROP TABLE IF EXISTS `vw_bi_emp_lucro_mensal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_emp_lucro_mensal`  AS SELECT `f`.`id_empresa` AS `id_empresa`, `f`.`mes` AS `mes`, (`f`.`total_vendas` - ifnull(`d`.`total_despesas`,0)) AS `lucro` FROM (`vw_bi_emp_vendas_mensal` `f` left join `vw_bi_emp_despesas_mensal` `d` on(((`d`.`id_empresa` = `f`.`id_empresa`) and (`d`.`mes` = `f`.`mes`)))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_emp_produtos_mais_vendidos`
--
DROP TABLE IF EXISTS `vw_bi_emp_produtos_mais_vendidos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_emp_produtos_mais_vendidos`  AS SELECT `i`.`id_empresa` AS `id_empresa`, `b`.`id_bateria` AS `id_bateria`, `b`.`modelo` AS `modelo`, `b`.`amperagem` AS `amperagem`, sum(`i`.`quantidade`) AS `total_vendido`, sum(`i`.`valor_total`) AS `faturamento` FROM (`tb_itens_atendimento` `i` join `tb_baterias` `b` on((`b`.`id_bateria` = `i`.`id_bateria`))) GROUP BY `i`.`id_empresa`, `b`.`id_bateria` ORDER BY sum(`i`.`quantidade`) DESC ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_emp_vendas_mensal`
--
DROP TABLE IF EXISTS `vw_bi_emp_vendas_mensal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_emp_vendas_mensal`  AS SELECT `tb_fluxo_caixa`.`id_empresa` AS `id_empresa`, date_format(`tb_fluxo_caixa`.`data_movimento`,'%Y-%m') AS `mes`, sum(`tb_fluxo_caixa`.`valor`) AS `total_vendas` FROM `tb_fluxo_caixa` WHERE (`tb_fluxo_caixa`.`tipo` = 'entrada') GROUP BY `tb_fluxo_caixa`.`id_empresa`, date_format(`tb_fluxo_caixa`.`data_movimento`,'%Y-%m') ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_sys_churn_rate`
--
DROP TABLE IF EXISTS `vw_bi_sys_churn_rate`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_sys_churn_rate`  AS SELECT date_format(`tb_empresas`.`data_cancelamento`,'%Y-%m') AS `mes`, count(0) AS `empresas_canceladas` FROM `tb_empresas` WHERE (`tb_empresas`.`status_conta` = 'cancelada') GROUP BY date_format(`tb_empresas`.`data_cancelamento`,'%Y-%m') ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_sys_crescimento_plataforma`
--
DROP TABLE IF EXISTS `vw_bi_sys_crescimento_plataforma`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_sys_crescimento_plataforma`  AS SELECT date_format(`tb_empresas`.`created_at`,'%Y-%m') AS `mes`, count(0) AS `novas_empresas` FROM `tb_empresas` GROUP BY date_format(`tb_empresas`.`created_at`,'%Y-%m') ORDER BY date_format(`tb_empresas`.`created_at`,'%Y-%m') ASC ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_sys_empresas_ativas_inativas`
--
DROP TABLE IF EXISTS `vw_bi_sys_empresas_ativas_inativas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_sys_empresas_ativas_inativas`  AS SELECT (select count(0) from `tb_empresas` where (`tb_empresas`.`status_conta` = 'ativa')) AS `empresas_ativas`, (select count(0) from `tb_empresas` where (`tb_empresas`.`status_conta` = 'inadimplente')) AS `empresas_inadimplentes`, (select count(0) from `tb_empresas` where (`tb_empresas`.`status_conta` = 'suspensa')) AS `empresas_suspensas`, (select count(0) from `tb_empresas` where (`tb_empresas`.`status_conta` = 'trial')) AS `empresas_trial` ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_sys_mrr`
--
DROP TABLE IF EXISTS `vw_bi_sys_mrr`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_sys_mrr`  AS SELECT `p`.`nome_plano` AS `nome_plano`, count(`a`.`id_assinatura`) AS `total_assinaturas`, sum(`p`.`valor_mensal`) AS `mrr` FROM (`tb_assinaturas_empresa` `a` join `tb_planos` `p` on((`p`.`id_plano` = `a`.`id_plano`))) WHERE (`a`.`status` = 'ativa') GROUP BY `p`.`nome_plano` ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_bi_sys_receita_mensal`
--
DROP TABLE IF EXISTS `vw_bi_sys_receita_mensal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_bi_sys_receita_mensal`  AS SELECT date_format(`tb_pagamentos_saas`.`data_pagamento`,'%Y-%m') AS `mes`, sum(`tb_pagamentos_saas`.`valor_pago`) AS `receita_total` FROM `tb_pagamentos_saas` GROUP BY date_format(`tb_pagamentos_saas`.`data_pagamento`,'%Y-%m') ORDER BY date_format(`tb_pagamentos_saas`.`data_pagamento`,'%Y-%m') DESC ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_atendimentos_analit`
--
DROP TABLE IF EXISTS `vw_emp_atendimentos_analit`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_atendimentos_analit`  AS SELECT `a`.`id_empresa` AS `id_empresa`, `a`.`id_atendimento` AS `id_atendimento`, `c`.`nome` AS `cliente`, `v`.`placa` AS `veiculo`, `b`.`modelo` AS `bateria`, `i`.`quantidade` AS `quantidade`, `i`.`valor_unitario` AS `valor_unitario`, `i`.`valor_total` AS `valor_total`, `a`.`data_atendimento` AS `data_atendimento` FROM ((((`tb_itens_atendimento` `i` join `tb_atendimentos` `a` on((`a`.`id_atendimento` = `i`.`id_atendimento`))) join `tb_clientes` `c` on((`c`.`id_cliente` = `a`.`id_cliente`))) join `tb_veiculos` `v` on((`v`.`id_veiculo` = `a`.`id_veiculo`))) join `tb_baterias` `b` on((`b`.`id_bateria` = `i`.`id_bateria`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_atendimentos_sint`
--
DROP TABLE IF EXISTS `vw_emp_atendimentos_sint`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_atendimentos_sint`  AS SELECT `a`.`id_empresa` AS `id_empresa`, `a`.`id_atendimento` AS `id_atendimento`, `c`.`nome` AS `cliente`, `u`.`nome` AS `tecnico`, `a`.`data_atendimento` AS `data_atendimento`, `a`.`status` AS `status` FROM ((`tb_atendimentos` `a` join `tb_clientes` `c` on((`c`.`id_cliente` = `a`.`id_cliente`))) join `tb_usuarios` `u` on((`u`.`id_usuario` = `a`.`id_usuario`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_clientes`
--
DROP TABLE IF EXISTS `vw_emp_clientes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_clientes`  AS SELECT `tb_clientes`.`id_empresa` AS `id_empresa`, `tb_clientes`.`id_cliente` AS `id_cliente`, `tb_clientes`.`nome` AS `nome`, `tb_clientes`.`telefone` AS `telefone`, `tb_clientes`.`email` AS `email`, `tb_clientes`.`cidade` AS `cidade`, `tb_clientes`.`estado` AS `estado`, `tb_clientes`.`created_at` AS `created_at` FROM `tb_clientes` ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_contas_pagar_analit`
--
DROP TABLE IF EXISTS `vw_emp_contas_pagar_analit`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_contas_pagar_analit`  AS SELECT `cp`.`id_empresa` AS `id_empresa`, `cp`.`id_conta_pagar` AS `id_conta_pagar`, `c`.`nome` AS `categoria`, `g`.`nome` AS `grupo`, `s`.`nome` AS `subgrupo`, `cp`.`descricao` AS `descricao`, `cp`.`valor` AS `valor`, `cp`.`data_vencimento` AS `data_vencimento`, `cp`.`data_pagamento` AS `data_pagamento`, `cp`.`status` AS `status` FROM (((`tb_contas_pagar` `cp` left join `tb_categorias` `c` on((`c`.`id_categoria` = `cp`.`id_categoria`))) left join `tb_grupos` `g` on((`g`.`id_grupo` = `cp`.`id_grupo`))) left join `tb_subgrupos` `s` on((`s`.`id_subgrupo` = `cp`.`id_subgrupo`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_contas_pagar_sint`
--
DROP TABLE IF EXISTS `vw_emp_contas_pagar_sint`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_contas_pagar_sint`  AS SELECT `tb_contas_pagar`.`id_empresa` AS `id_empresa`, `tb_contas_pagar`.`id_conta_pagar` AS `id_conta_pagar`, `tb_contas_pagar`.`descricao` AS `descricao`, `tb_contas_pagar`.`valor` AS `valor`, `tb_contas_pagar`.`data_vencimento` AS `data_vencimento`, `tb_contas_pagar`.`status` AS `status` FROM `tb_contas_pagar` ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_contas_receber_analit`
--
DROP TABLE IF EXISTS `vw_emp_contas_receber_analit`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_contas_receber_analit`  AS SELECT `cr`.`id_empresa` AS `id_empresa`, `cr`.`id_conta_receber` AS `id_conta_receber`, `c`.`nome` AS `cliente`, `cr`.`valor` AS `valor`, `cr`.`data_vencimento` AS `data_vencimento`, `cr`.`data_recebimento` AS `data_recebimento`, `cr`.`status` AS `status` FROM (`tb_contas_receber` `cr` left join `tb_clientes` `c` on((`c`.`id_cliente` = `cr`.`id_cliente`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_contas_receber_sint`
--
DROP TABLE IF EXISTS `vw_emp_contas_receber_sint`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_contas_receber_sint`  AS SELECT `tb_contas_receber`.`id_empresa` AS `id_empresa`, `tb_contas_receber`.`id_conta_receber` AS `id_conta_receber`, `tb_contas_receber`.`valor` AS `valor`, `tb_contas_receber`.`data_vencimento` AS `data_vencimento`, `tb_contas_receber`.`status` AS `status` FROM `tb_contas_receber` ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_dashboard`
--
DROP TABLE IF EXISTS `vw_emp_dashboard`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_dashboard`  AS SELECT `e`.`id_empresa` AS `id_empresa`, (select count(0) from `tb_clientes` where (`tb_clientes`.`id_empresa` = `e`.`id_empresa`)) AS `total_clientes`, (select count(0) from `tb_atendimentos` where (`tb_atendimentos`.`id_empresa` = `e`.`id_empresa`)) AS `total_atendimentos`, (select sum(`tb_contas_receber`.`valor`) from `tb_contas_receber` where ((`tb_contas_receber`.`status` = 'pendente') and (`tb_contas_receber`.`id_empresa` = `e`.`id_empresa`))) AS `receber_pendentes`, (select sum(`tb_contas_pagar`.`valor`) from `tb_contas_pagar` where ((`tb_contas_pagar`.`status` = 'pendente') and (`tb_contas_pagar`.`id_empresa` = `e`.`id_empresa`))) AS `pagar_pendentes`, (select sum(`tb_fluxo_caixa`.`valor`) from `tb_fluxo_caixa` where ((`tb_fluxo_caixa`.`tipo` = 'entrada') and (`tb_fluxo_caixa`.`id_empresa` = `e`.`id_empresa`))) AS `total_receita`, (select sum(`tb_fluxo_caixa`.`valor`) from `tb_fluxo_caixa` where ((`tb_fluxo_caixa`.`tipo` = 'saida') and (`tb_fluxo_caixa`.`id_empresa` = `e`.`id_empresa`))) AS `total_despesas` FROM `tb_empresas` AS `e` ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_despesas_mes`
--
DROP TABLE IF EXISTS `vw_emp_despesas_mes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_despesas_mes`  AS SELECT `tb_contas_pagar`.`id_empresa` AS `id_empresa`, date_format(`tb_contas_pagar`.`data_vencimento`,'%Y-%m') AS `mes`, sum(`tb_contas_pagar`.`valor`) AS `total_despesas` FROM `tb_contas_pagar` GROUP BY `tb_contas_pagar`.`id_empresa`, date_format(`tb_contas_pagar`.`data_vencimento`,'%Y-%m') ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_estoque`
--
DROP TABLE IF EXISTS `vw_emp_estoque`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_estoque`  AS SELECT `e`.`id_empresa` AS `id_empresa`, `b`.`codigo` AS `codigo`, `b`.`modelo` AS `modelo`, `b`.`amperagem` AS `amperagem`, `e`.`quantidade_atual` AS `quantidade_atual`, `b`.`preco_venda` AS `preco_venda`, `b`.`preco_custo` AS `preco_custo` FROM (`tb_estoque` `e` join `tb_baterias` `b` on((`b`.`id_bateria` = `e`.`id_bateria`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_faturamento_mensal`
--
DROP TABLE IF EXISTS `vw_emp_faturamento_mensal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_faturamento_mensal`  AS SELECT `tb_fluxo_caixa`.`id_empresa` AS `id_empresa`, date_format(`tb_fluxo_caixa`.`data_movimento`,'%Y-%m') AS `mes`, sum(`tb_fluxo_caixa`.`valor`) AS `receita` FROM `tb_fluxo_caixa` WHERE (`tb_fluxo_caixa`.`tipo` = 'entrada') GROUP BY `tb_fluxo_caixa`.`id_empresa`, date_format(`tb_fluxo_caixa`.`data_movimento`,'%Y-%m') ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_fluxo_caixa`
--
DROP TABLE IF EXISTS `vw_emp_fluxo_caixa`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_fluxo_caixa`  AS SELECT `tb_fluxo_caixa`.`id_empresa` AS `id_empresa`, `tb_fluxo_caixa`.`tipo` AS `tipo`, sum(`tb_fluxo_caixa`.`valor`) AS `total`, cast(`tb_fluxo_caixa`.`data_movimento` as date) AS `dia` FROM `tb_fluxo_caixa` GROUP BY `tb_fluxo_caixa`.`id_empresa`, `tb_fluxo_caixa`.`tipo`, cast(`tb_fluxo_caixa`.`data_movimento` as date) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_mov_estoque`
--
DROP TABLE IF EXISTS `vw_emp_mov_estoque`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_mov_estoque`  AS SELECT `m`.`id_empresa` AS `id_empresa`, `m`.`id_movimentacao` AS `id_movimentacao`, `b`.`codigo` AS `codigo`, `b`.`modelo` AS `modelo`, `m`.`tipo` AS `tipo`, `m`.`origem` AS `origem`, `m`.`quantidade` AS `quantidade`, `m`.`valor_unitario` AS `valor_unitario`, `m`.`created_at` AS `data_movimento` FROM (`tb_movimentacao_estoque` `m` join `tb_baterias` `b` on((`b`.`id_bateria` = `m`.`id_bateria`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_emp_top_produtos`
--
DROP TABLE IF EXISTS `vw_emp_top_produtos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_emp_top_produtos`  AS SELECT `i`.`id_empresa` AS `id_empresa`, `b`.`modelo` AS `modelo`, sum(`i`.`quantidade`) AS `total_vendido` FROM (`tb_itens_atendimento` `i` join `tb_baterias` `b` on((`b`.`id_bateria` = `i`.`id_bateria`))) GROUP BY `i`.`id_empresa`, `b`.`modelo` ORDER BY sum(`i`.`quantidade`) DESC ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_sys_assinaturas`
--
DROP TABLE IF EXISTS `vw_sys_assinaturas`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_sys_assinaturas`  AS SELECT `e`.`id_empresa` AS `id_empresa`, `e`.`nome_fantasia` AS `nome_fantasia`, `a`.`id_assinatura` AS `id_assinatura`, `p`.`nome_plano` AS `nome_plano`, `a`.`status` AS `status`, `a`.`em_trial` AS `em_trial`, `a`.`data_inicio` AS `data_inicio`, `a`.`data_fim` AS `data_fim` FROM ((`tb_assinaturas_empresa` `a` join `tb_empresas` `e` on((`e`.`id_empresa` = `a`.`id_empresa`))) join `tb_planos` `p` on((`p`.`id_plano` = `a`.`id_plano`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_sys_dashboard`
--
DROP TABLE IF EXISTS `vw_sys_dashboard`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_sys_dashboard`  AS SELECT (select count(0) from `tb_empresas`) AS `total_empresas`, (select count(0) from `tb_empresas` where (`tb_empresas`.`status_conta` = 'ativa')) AS `empresas_ativas`, (select count(0) from `tb_empresas` where (`tb_empresas`.`status_conta` = 'inadimplente')) AS `empresas_inadimplentes`, (select count(0) from `tb_assinaturas_empresa` where (`tb_assinaturas_empresa`.`em_trial` = 1)) AS `empresas_trial`, (select sum(`tb_pagamentos_saas`.`valor_pago`) from `tb_pagamentos_saas`) AS `receita_total`, (select sum(`tb_pagamentos_saas`.`valor_pago`) from `tb_pagamentos_saas` where (month(`tb_pagamentos_saas`.`data_pagamento`) = month(now()))) AS `receita_mes_atual` ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_sys_empresas_inadimplentes`
--
DROP TABLE IF EXISTS `vw_sys_empresas_inadimplentes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_sys_empresas_inadimplentes`  AS SELECT `e`.`id_empresa` AS `id_empresa`, `e`.`nome_fantasia` AS `nome_fantasia`, `c`.`id_cobranca` AS `id_cobranca`, `c`.`valor_cobranca` AS `valor_cobranca`, `c`.`data_vencimento` AS `data_vencimento`, `c`.`status` AS `status` FROM (`tb_cobrancas_saas` `c` join `tb_empresas` `e` on((`e`.`id_empresa` = `c`.`id_empresa`))) WHERE (`c`.`status` = 'vencido') ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_sys_empresas_status`
--
DROP TABLE IF EXISTS `vw_sys_empresas_status`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_sys_empresas_status`  AS SELECT `e`.`id_empresa` AS `id_empresa`, `e`.`razao_social` AS `razao_social`, `e`.`nome_fantasia` AS `nome_fantasia`, `e`.`cnpj` AS `cnpj`, `e`.`email_contato` AS `email_contato`, `e`.`telefone` AS `telefone`, `e`.`status_conta` AS `status_conta`, `e`.`created_at` AS `data_cadastro`, `a`.`id_plano` AS `id_plano`, `p`.`nome_plano` AS `nome_plano`, `p`.`valor_mensal` AS `valor_mensal` FROM ((`tb_empresas` `e` left join `tb_assinaturas_empresa` `a` on((`a`.`id_empresa` = `e`.`id_empresa`))) left join `tb_planos` `p` on((`p`.`id_plano` = `a`.`id_plano`))) ;

-- --------------------------------------------------------

--
-- Estrutura para view `vw_sys_faturamento_mensal`
--
DROP TABLE IF EXISTS `vw_sys_faturamento_mensal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_sys_faturamento_mensal`  AS SELECT date_format(`tb_pagamentos_saas`.`data_pagamento`,'%Y-%m') AS `mes`, sum(`tb_pagamentos_saas`.`valor_pago`) AS `total_receita` FROM `tb_pagamentos_saas` GROUP BY date_format(`tb_pagamentos_saas`.`data_pagamento`,'%Y-%m') ;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `tb_assinaturas_empresa`
--
ALTER TABLE `tb_assinaturas_empresa`
  ADD CONSTRAINT `fk_assinatura_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_assinatura_plano` FOREIGN KEY (`id_plano`) REFERENCES `tb_planos` (`id_plano`);

--
-- Restrições para tabelas `tb_atendimentos`
--
ALTER TABLE `tb_atendimentos`
  ADD CONSTRAINT `fk_atendimentos_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `tb_clientes` (`id_cliente`),
  ADD CONSTRAINT `fk_atendimentos_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_atendimentos_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`),
  ADD CONSTRAINT `fk_atendimentos_veiculo` FOREIGN KEY (`id_veiculo`) REFERENCES `tb_veiculos` (`id_veiculo`);

--
-- Restrições para tabelas `tb_baterias`
--
ALTER TABLE `tb_baterias`
  ADD CONSTRAINT `fk_baterias_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `tb_categorias` (`id_categoria`),
  ADD CONSTRAINT `fk_baterias_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_baterias_grupo` FOREIGN KEY (`id_grupo`) REFERENCES `tb_grupos` (`id_grupo`),
  ADD CONSTRAINT `fk_baterias_subgrupo` FOREIGN KEY (`id_subgrupo`) REFERENCES `tb_subgrupos` (`id_subgrupo`);

--
-- Restrições para tabelas `tb_categorias`
--
ALTER TABLE `tb_categorias`
  ADD CONSTRAINT `fk_categorias_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_clientes`
--
ALTER TABLE `tb_clientes`
  ADD CONSTRAINT `fk_clientes_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_cobrancas_saas`
--
ALTER TABLE `tb_cobrancas_saas`
  ADD CONSTRAINT `fk_cobranca_assinatura` FOREIGN KEY (`id_assinatura`) REFERENCES `tb_assinaturas_empresa` (`id_assinatura`),
  ADD CONSTRAINT `fk_cobranca_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_contas_pagar`
--
ALTER TABLE `tb_contas_pagar`
  ADD CONSTRAINT `fk_cp_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `tb_categorias` (`id_categoria`),
  ADD CONSTRAINT `fk_cp_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_cp_finalizadora` FOREIGN KEY (`id_finalizadora`) REFERENCES `tb_finalizadoras` (`id_finalizadora`),
  ADD CONSTRAINT `fk_cp_grupo` FOREIGN KEY (`id_grupo`) REFERENCES `tb_grupos` (`id_grupo`),
  ADD CONSTRAINT `fk_cp_subgrupo` FOREIGN KEY (`id_subgrupo`) REFERENCES `tb_subgrupos` (`id_subgrupo`);

--
-- Restrições para tabelas `tb_contas_receber`
--
ALTER TABLE `tb_contas_receber`
  ADD CONSTRAINT `fk_cr_atendimento` FOREIGN KEY (`id_atendimento`) REFERENCES `tb_atendimentos` (`id_atendimento`),
  ADD CONSTRAINT `fk_cr_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `tb_clientes` (`id_cliente`),
  ADD CONSTRAINT `fk_cr_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_cr_finalizadora` FOREIGN KEY (`id_finalizadora`) REFERENCES `tb_finalizadoras` (`id_finalizadora`);

--
-- Restrições para tabelas `tb_estoque`
--
ALTER TABLE `tb_estoque`
  ADD CONSTRAINT `fk_estoque_bateria` FOREIGN KEY (`id_bateria`) REFERENCES `tb_baterias` (`id_bateria`),
  ADD CONSTRAINT `fk_estoque_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_finalizadoras`
--
ALTER TABLE `tb_finalizadoras`
  ADD CONSTRAINT `fk_finalizadoras_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_fluxo_caixa`
--
ALTER TABLE `tb_fluxo_caixa`
  ADD CONSTRAINT `fk_fluxo_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_fluxo_finalizadora` FOREIGN KEY (`id_finalizadora`) REFERENCES `tb_finalizadoras` (`id_finalizadora`);

--
-- Restrições para tabelas `tb_grupos`
--
ALTER TABLE `tb_grupos`
  ADD CONSTRAINT `fk_grupos_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `tb_categorias` (`id_categoria`),
  ADD CONSTRAINT `fk_grupos_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_historico_licenca`
--
ALTER TABLE `tb_historico_licenca`
  ADD CONSTRAINT `fk_histlic_assinatura` FOREIGN KEY (`id_assinatura`) REFERENCES `tb_assinaturas_empresa` (`id_assinatura`),
  ADD CONSTRAINT `fk_histlic_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_histlic_sysuser` FOREIGN KEY (`alterado_por_sys_usuario`) REFERENCES `tb_sys_usuarios` (`id_sys_usuario`);

--
-- Restrições para tabelas `tb_itens_atendimento`
--
ALTER TABLE `tb_itens_atendimento`
  ADD CONSTRAINT `fk_itensat_atendimento` FOREIGN KEY (`id_atendimento`) REFERENCES `tb_atendimentos` (`id_atendimento`),
  ADD CONSTRAINT `fk_itensat_bateria` FOREIGN KEY (`id_bateria`) REFERENCES `tb_baterias` (`id_bateria`),
  ADD CONSTRAINT `fk_itensat_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_log_acoes`
--
ALTER TABLE `tb_log_acoes`
  ADD CONSTRAINT `fk_log_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_log_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`);

--
-- Restrições para tabelas `tb_movimentacao_estoque`
--
ALTER TABLE `tb_movimentacao_estoque`
  ADD CONSTRAINT `fk_movestoque_bateria` FOREIGN KEY (`id_bateria`) REFERENCES `tb_baterias` (`id_bateria`),
  ADD CONSTRAINT `fk_movestoque_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_movestoque_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`);

--
-- Restrições para tabelas `tb_pagamentos_atendimento`
--
ALTER TABLE `tb_pagamentos_atendimento`
  ADD CONSTRAINT `tb_pagamentos_atendimento_ibfk_1` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `tb_pagamentos_atendimento_ibfk_2` FOREIGN KEY (`id_atendimento`) REFERENCES `tb_atendimentos` (`id_atendimento`),
  ADD CONSTRAINT `tb_pagamentos_atendimento_ibfk_3` FOREIGN KEY (`id_finalizadora`) REFERENCES `tb_finalizadoras` (`id_finalizadora`);

--
-- Restrições para tabelas `tb_pagamentos_saas`
--
ALTER TABLE `tb_pagamentos_saas`
  ADD CONSTRAINT `fk_pagamento_cobranca` FOREIGN KEY (`id_cobranca`) REFERENCES `tb_cobrancas_saas` (`id_cobranca`),
  ADD CONSTRAINT `fk_pagamento_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_sessoes`
--
ALTER TABLE `tb_sessoes`
  ADD CONSTRAINT `fk_sessoes_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_sessoes_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `tb_usuarios` (`id_usuario`);

--
-- Restrições para tabelas `tb_subgrupos`
--
ALTER TABLE `tb_subgrupos`
  ADD CONSTRAINT `fk_subgrupos_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `tb_categorias` (`id_categoria`),
  ADD CONSTRAINT `fk_subgrupos_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`),
  ADD CONSTRAINT `fk_subgrupos_grupo` FOREIGN KEY (`id_grupo`) REFERENCES `tb_grupos` (`id_grupo`);

--
-- Restrições para tabelas `tb_sys_sessoes`
--
ALTER TABLE `tb_sys_sessoes`
  ADD CONSTRAINT `tb_sys_sessoes_ibfk_1` FOREIGN KEY (`id_sys_usuario`) REFERENCES `tb_sys_usuarios` (`id_sys_usuario`);

--
-- Restrições para tabelas `tb_usuarios`
--
ALTER TABLE `tb_usuarios`
  ADD CONSTRAINT `fk_usuarios_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);

--
-- Restrições para tabelas `tb_veiculos`
--
ALTER TABLE `tb_veiculos`
  ADD CONSTRAINT `fk_veiculos_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `tb_clientes` (`id_cliente`),
  ADD CONSTRAINT `fk_veiculos_empresa` FOREIGN KEY (`id_empresa`) REFERENCES `tb_empresas` (`id_empresa`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
