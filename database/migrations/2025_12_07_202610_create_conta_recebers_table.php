<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_contas_receber', function (Blueprint $table) {
            $table->bigIncrements('id_conta_receber');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_atendimento')->nullable()->constrained('tb_atendimentos', 'id_atendimento');
            $table->foreignId('id_cliente')->nullable()->constrained('tb_clientes', 'id_cliente');
            $table->foreignId('id_finalizadora')->nullable()->constrained('tb_finalizadoras', 'id_finalizadora');
            $table->decimal('valor', 10, 2);
            $table->date('data_vencimento');
            $table->date('data_recebimento')->nullable();
            $table->enum('status', ['pendente', 'recebido', 'cancelado'])->default('pendente');
            $table->text('observacao')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_contas_receber');
    }
};
