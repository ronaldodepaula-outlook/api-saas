<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_sessoes', function (Blueprint $table) {
            $table->bigIncrements('id_sessao');
            $table->foreignId('id_usuario')->constrained('tb_usuarios', 'id_usuario');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->string('token', 255);
            $table->string('ip', 100)->nullable();
            $table->string('device', 200)->nullable();
            $table->dateTime('data_expiracao');
            $table->timestamp('created_at')->useCurrent();
            $table->unique('token');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_sessoes');
    }
};
