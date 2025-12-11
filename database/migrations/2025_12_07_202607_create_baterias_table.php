<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_baterias', function (Blueprint $table) {
            $table->bigIncrements('id_bateria');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->string('codigo', 50);
            $table->string('modelo', 150);
            $table->integer('amperagem');
            $table->integer('garantia_meses');
            $table->decimal('preco_venda', 10, 2);
            $table->decimal('preco_custo', 10, 2)->nullable();
            $table->foreignId('id_categoria')->nullable()->constrained('tb_categorias', 'id_categoria');
            $table->foreignId('id_grupo')->nullable()->constrained('tb_grupos', 'id_grupo');
            $table->foreignId('id_subgrupo')->nullable()->constrained('tb_subgrupos', 'id_subgrupo');
            $table->tinyInteger('ativo')->default(1);
            $table->timestamps();
            $table->unique(['codigo', 'id_empresa']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_baterias');
    }
};
