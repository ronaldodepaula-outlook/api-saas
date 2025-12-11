<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_contas_pagar', function (Blueprint $table) {
            $table->bigIncrements('id_conta_pagar');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_categoria')->nullable()->constrained('tb_categorias', 'id_categoria');
            $table->foreignId('id_grupo')->nullable()->constrained('tb_grupos', 'id_grupo');
            $table->foreignId('id_subgrupo')->nullable()->constrained('tb_subgrupos', 'id_subgrupo');
            $table->string('descricao', 255);
            $table->decimal('valor', 10, 2);
            $table->date('data_vencimento');
            $table->date('data_pagamento')->nullable();
            $table->foreignId('id_finalizadora')->nullable()->constrained('tb_finalizadoras', 'id_finalizadora');
            $table->enum('status', ['pendente', 'pago', 'cancelado'])->default('pendente');
            $table->text('observacao')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_contas_pagar');
    }
};
