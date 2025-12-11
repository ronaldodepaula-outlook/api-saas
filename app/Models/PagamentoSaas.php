<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PagamentoSaas extends Model
{
    protected $table = 'tb_pagamentos_saas';
    protected $primaryKey = 'id_pagamento';
    public $timestamps = true;

    protected $fillable = [
        'id_cobranca',
        'id_empresa',
        'valor_pago',
        'data_pagamento',
        'meio_pagamento',
        'codigo_transacao',
        'observacao',
    ];

    public function cobranca()
    {
        return $this->belongsTo(CobrancaSaas::class, 'id_cobranca', 'id_cobranca');
    }

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }
}
