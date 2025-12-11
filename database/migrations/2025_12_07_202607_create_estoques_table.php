<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_estoque', function (Blueprint $table) {
            $table->bigIncrements('id_estoque');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->foreignId('id_bateria')->constrained('tb_baterias', 'id_bateria');
            $table->integer('quantidade_atual')->default(0);
            $table->timestamps();
            $table->unique(['id_bateria', 'id_empresa']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_estoque');
    }
};
