<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_clientes', function (Blueprint $table) {
            $table->bigIncrements('id_cliente');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->string('nome', 120);
            $table->string('telefone', 20)->nullable();
            $table->string('email', 150)->nullable();
            $table->string('endereco', 255)->nullable();
            $table->string('cidade', 120)->nullable();
            $table->char('estado', 2)->nullable();
            $table->string('cep', 10)->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_clientes');
    }
};
