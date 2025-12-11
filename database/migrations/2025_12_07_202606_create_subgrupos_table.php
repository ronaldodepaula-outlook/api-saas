<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_subgrupos', function (Blueprint $table) {
            $table->bigIncrements('id_subgrupo');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_categoria')->constrained('tb_categorias', 'id_categoria');
            $table->foreignId('id_grupo')->constrained('tb_grupos', 'id_grupo');
            $table->string('nome', 150);
            $table->string('descricao', 255)->nullable();
            $table->tinyInteger('ativo')->default(1);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_subgrupos');
    }
};
