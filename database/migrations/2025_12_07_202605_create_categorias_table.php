<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_categorias', function (Blueprint $table) {
            $table->bigIncrements('id_categoria');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->string('nome', 150);
            $table->string('descricao', 255)->nullable();
            $table->tinyInteger('ativo')->default(1);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_categorias');
    }
};
