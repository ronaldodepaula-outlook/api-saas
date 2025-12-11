<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_empresas', function (Blueprint $table) {
            $table->bigIncrements('id_empresa');
            $table->string('razao_social', 200);
            $table->string('nome_fantasia', 200)->nullable();
            $table->string('cnpj', 18)->unique();
            $table->string('inscricao_estadual', 30)->nullable();
            $table->string('telefone', 20)->nullable();
            $table->string('email_contato', 150);
            $table->string('endereco', 255)->nullable();
            $table->string('cidade', 120)->nullable();
            $table->char('estado', 2)->nullable();
            $table->string('cep', 10)->nullable();
            $table->enum('status_conta', ['trial', 'ativa', 'inadimplente', 'suspensa', 'cancelada'])->default('trial');
            $table->date('data_ativacao')->nullable();
            $table->date('data_cancelamento')->nullable();
            $table->string('motivo_cancelamento', 255)->nullable();
            $table->tinyInteger('ativo')->default(1);
            $table->timestamps();
            $table->unique('email_contato');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_empresas');
    }
};
