<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_cobrancas_saas', function (Blueprint $table) {
            $table->bigIncrements('id_cobranca');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_assinatura')->constrained('tb_assinaturas_empresa', 'id_assinatura');
            $table->date('periodo_inicio');
            $table->date('periodo_fim');
            $table->decimal('valor_cobranca', 10, 2);
            $table->date('data_vencimento');
            $table->enum('status', ['pendente', 'pago', 'cancelado', 'vencido'])->default('pendente');
            $table->timestamp('criado_em')->useCurrent();
            $table->timestamp('atualizado_em')->useCurrent()->useCurrentOnUpdate();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_cobrancas_saas');
    }
};
