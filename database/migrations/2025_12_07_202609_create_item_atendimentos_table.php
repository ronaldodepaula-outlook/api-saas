<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_itens_atendimento', function (Blueprint $table) {
            $table->bigIncrements('id_item');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_atendimento')->constrained('tb_atendimentos', 'id_atendimento');
            $table->foreignId('id_bateria')->constrained('tb_baterias', 'id_bateria');
            $table->integer('quantidade');
            $table->decimal('valor_unitario', 10, 2);
            $table->decimal('valor_total', 10, 2);
            $table->timestamp('created_at')->useCurrent();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_itens_atendimento');
    }
};
