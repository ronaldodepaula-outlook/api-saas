<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        // Criar a view de análise de estoque por empresa
        DB::statement("
            CREATE OR REPLACE VIEW vw_bi_emp_estoque_analitico AS
            SELECT
                e.id_empresa,
                e.id_estoque,
                e.id_bateria,
                b.codigo AS codigo_bateria,
                b.modelo AS modelo_bateria,
                b.amperagem,
                b.garantia_meses,
                b.preco_venda,
                b.preco_custo,
                c.id_categoria,
                c.nome AS categoria_nome,
                g.id_grupo,
                g.nome AS grupo_nome,
                sg.id_subgrupo,
                sg.nome AS subgrupo_nome,
                e.quantidade,
                CASE
                    WHEN e.quantidade <= 5 THEN 'BAIXO'
                    WHEN e.quantidade <= 15 THEN 'MÉDIO'
                    ELSE 'ALTO'
                END AS nivel_estoque,
                (e.quantidade * b.preco_custo) AS valor_estoque_custo,
                (e.quantidade * b.preco_venda) AS valor_estoque_venda,
                e.created_at,
                e.updated_at
            FROM tb_estoques e
            INNER JOIN tb_baterias b ON e.id_bateria = b.id_bateria AND e.id_empresa = b.id_empresa
            LEFT JOIN tb_categorias c ON b.id_categoria = c.id_categoria AND b.id_empresa = c.id_empresa
            LEFT JOIN tb_grupos g ON b.id_grupo = g.id_grupo AND b.id_empresa = g.id_empresa
            LEFT JOIN tb_subgrupos sg ON b.id_subgrupo = sg.id_subgrupo AND b.id_empresa = sg.id_empresa
            WHERE e.id_empresa IS NOT NULL AND e.id_bateria IS NOT NULL
        ");
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        DB::statement('DROP VIEW IF EXISTS vw_bi_emp_estoque_analitico');
    }
};
