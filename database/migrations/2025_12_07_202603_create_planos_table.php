<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_planos', function (Blueprint $table) {
            $table->bigIncrements('id_plano');
            $table->string('nome_plano', 100);
            $table->text('descricao')->nullable();
            $table->decimal('valor_mensal', 10, 2);
            $table->integer('limite_usuarios')->nullable();
            $table->integer('limite_lojas')->nullable();
            $table->tinyInteger('ativo')->default(1);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_planos');
    }
};
