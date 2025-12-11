<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_usuarios', function (Blueprint $table) {
            $table->bigIncrements('id_usuario');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->string('nome', 120);
            $table->string('email', 150);
            $table->string('senha', 255);
            $table->string('telefone', 20)->nullable();
            $table->enum('perfil', ['owner', 'admin', 'vendedor', 'tecnico'])->default('vendedor');
            $table->tinyInteger('ativo')->default(1);
            $table->timestamps();
            $table->unique(['email', 'id_empresa']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_usuarios');
    }
};
