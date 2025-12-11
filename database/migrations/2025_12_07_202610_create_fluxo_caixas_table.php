<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_fluxo_caixa', function (Blueprint $table) {
            $table->bigIncrements('id_fluxo');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->enum('tipo', ['entrada', 'saida']);
            $table->decimal('valor', 10, 2);
            $table->foreignId('id_finalizadora')->nullable()->constrained('tb_finalizadoras', 'id_finalizadora');
            $table->enum('origem', ['venda', 'conta_receber', 'conta_pagar', 'ajuste', 'outros']);
            $table->unsignedBigInteger('referencia_id')->nullable();
            $table->dateTime('data_movimento');
            $table->text('observacao')->nullable();
            $table->timestamp('created_at')->useCurrent();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_fluxo_caixa');
    }
};
