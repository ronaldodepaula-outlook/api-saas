<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // Recriar view usando ANY_VALUE() para compatibilidade com sql_mode=ONLY_FULL_GROUP_BY
        DB::statement("
            CREATE OR REPLACE VIEW vw_bi_emp_indicadores_gerais AS
            SELECT
                e.id_empresa,
                ANY_VALUE(e.razao_social) as razao_social,
                ANY_VALUE(e.nome_fantasia) as nome_fantasia,
                COUNT(DISTINCT c.id_cliente) as total_clientes,
                COUNT(DISTINCT v.id_veiculo) as total_veiculos,
                COUNT(DISTINCT a.id_atendimento) as total_atendimentos,
                COUNT(DISTINCT CASE WHEN a.status = 'concluido' THEN a.id_atendimento END) as atendimentos_concluidos,
                COALESCE(SUM(CASE WHEN cr.status = 'recebido' THEN cr.valor ELSE 0 END), 0) as valor_total_recebido,
                COALESCE(SUM(CASE WHEN cr.status = 'pendente' THEN cr.valor ELSE 0 END), 0) as valor_total_pendente,
                COALESCE(SUM(CASE WHEN cp.status = 'pago' THEN cp.valor ELSE 0 END), 0) as valor_contas_pagar_pago,
                COALESCE(SUM(CASE WHEN cp.status = 'pendente' THEN cp.valor ELSE 0 END), 0) as valor_contas_pagar_pendente,
                COALESCE(SUM(est.quantidade_atual), 0) as total_itens_estoque,
                ANY_VALUE(e.created_at) as created_at,
                NOW() as data_consulta
            FROM tb_empresas e
            LEFT JOIN tb_clientes c ON e.id_empresa = c.id_empresa
            LEFT JOIN tb_veiculos v ON e.id_empresa = v.id_empresa
            LEFT JOIN tb_atendimentos a ON e.id_empresa = a.id_empresa
            LEFT JOIN tb_contas_receber cr ON e.id_empresa = cr.id_empresa
            LEFT JOIN tb_contas_pagar cp ON e.id_empresa = cp.id_empresa
            LEFT JOIN tb_estoque est ON e.id_empresa = est.id_empresa
            GROUP BY e.id_empresa
        ");
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        DB::statement('DROP VIEW IF EXISTS vw_bi_emp_indicadores_gerais');
    }
};
