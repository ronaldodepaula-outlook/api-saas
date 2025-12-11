<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tb_pagamentos_saas', function (Blueprint $table) {
            $table->bigIncrements('id_pagamento');
            $table->foreignId('id_cobranca')->constrained('tb_cobrancas_saas', 'id_cobranca');
            $table->foreignId('id_empresa')->constrained('tb_empresas', 'id_empresa');
            $table->decimal('valor_pago', 10, 2);
            $table->dateTime('data_pagamento');
            $table->enum('meio_pagamento', ['boleto', 'cartao_credito', 'pix', 'transferencia', 'outros']);
            $table->string('codigo_transacao', 150)->nullable();
            $table->string('observacao', 255)->nullable();
            $table->timestamp('created_at')->useCurrent();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tb_pagamentos_saas');
    }
};
