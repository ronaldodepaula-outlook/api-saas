<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ContaPagar extends Model
{
    use HasFactory;

    protected $table = 'tb_contas_pagar';
    protected $primaryKey = 'id_conta_pagar';
    public $timestamps = true;

    protected $fillable = [
        'id_empresa',
        'id_categoria',
        'id_grupo',
        'id_subgrupo',
        'descricao',
        'valor',
        'data_vencimento',
        'data_pagamento',
        'id_finalizadora',
        'status',
        'observacao',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }

    public function finalizadora()
    {
        return $this->belongsTo(Finalizadora::class, 'id_finalizadora', 'id_finalizadora');
    }
}
