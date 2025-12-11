<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_movimentacao_estoque', function (Blueprint $table) {
            $table->bigIncrements('id_movimentacao');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_bateria')->constrained('tb_baterias', 'id_bateria');
            $table->foreignId('id_usuario')->constrained('tb_usuarios', 'id_usuario');
            $table->enum('tipo', ['entrada', 'saida'])->default('entrada');
            $table->enum('origem', ['compra', 'venda', 'garantia', 'ajuste'])->default('compra');
            $table->integer('quantidade');
            $table->decimal('valor_unitario', 10, 2)->nullable();
            $table->unsignedBigInteger('id_referencia')->nullable();
            $table->string('observacao', 255)->nullable();
            $table->timestamp('created_at')->useCurrent();
            $table->foreign('id_empresa')->references('id_empresa')->on('tb_empresas');
            $table->foreign('id_bateria')->references('id_bateria')->on('tb_baterias');
            $table->foreign('id_usuario')->references('id_usuario')->on('tb_usuarios');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_movimentacao_estoque');
    }
};
