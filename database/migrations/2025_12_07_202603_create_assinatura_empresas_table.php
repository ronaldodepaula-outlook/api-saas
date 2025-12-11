<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_assinaturas_empresa', function (Blueprint $table) {
            $table->bigIncrements('id_assinatura');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_plano')->constrained('tb_planos', 'id_plano');
            $table->date('data_inicio');
            $table->date('data_fim')->nullable();
            $table->enum('tipo_cobranca', ['mensal', 'anual'])->default('mensal');
            $table->unsignedTinyInteger('dia_cobranca')->default(1);
            $table->enum('status', ['ativa', 'em_atraso', 'suspensa', 'cancelada'])->default('ativa');
            $table->tinyInteger('em_trial')->default(0);
            $table->date('data_fim_trial')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_assinaturas_empresa');
    }
};
