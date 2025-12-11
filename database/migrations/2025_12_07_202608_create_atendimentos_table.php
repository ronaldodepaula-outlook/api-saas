<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_atendimentos', function (Blueprint $table) {
            $table->bigIncrements('id_atendimento');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_usuario')->constrained('tb_usuarios', 'id_usuario');
            $table->foreignId('id_cliente')->constrained('tb_clientes', 'id_cliente');
            $table->foreignId('id_veiculo')->nullable()->constrained('tb_veiculos', 'id_veiculo');
            $table->dateTime('data_atendimento');
            $table->enum('status', ['aberto', 'concluido', 'cancelado'])->default('aberto');
            $table->text('observacoes')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_atendimentos');
    }
};
