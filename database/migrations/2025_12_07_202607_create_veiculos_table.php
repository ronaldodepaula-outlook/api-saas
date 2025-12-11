<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_veiculos', function (Blueprint $table) {
            $table->bigIncrements('id_veiculo');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_cliente')->constrained('tb_clientes', 'id_cliente');
            $table->string('placa', 10);
            $table->string('modelo', 150)->nullable();
            $table->string('marca', 100)->nullable();
            $table->integer('ano')->nullable();
            $table->timestamps();
            $table->unique(['placa', 'id_empresa']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_veiculos');
    }
};
