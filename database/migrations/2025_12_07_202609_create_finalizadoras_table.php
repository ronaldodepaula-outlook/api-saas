<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_finalizadoras', function (Blueprint $table) {
            $table->bigIncrements('id_finalizadora');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->string('nome', 120);
            $table->enum('tipo', ['entrada', 'saida', 'ambos'])->default('ambos');
            $table->tinyInteger('ativo')->default(1);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_finalizadoras');
    }
};
