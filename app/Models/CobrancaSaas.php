<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CobrancaSaas extends Model
{
    protected $table = 'tb_cobrancas_saas';
    protected $primaryKey = 'id_cobranca';
    public $timestamps = false;

    protected $fillable = [
        'id_empresa',
        'id_assinatura',
        'periodo_inicio',
        'periodo_fim',
        'valor_cobranca',
        'data_vencimento',
        'status',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }

    public function assinatura()
    {
        return $this->belongsTo(AssinaturaEmpresa::class, 'id_assinatura', 'id_assinatura');
    }

    public function pagamentos()
    {
        return $this->hasMany(PagamentoSaas::class, 'id_cobranca', 'id_cobranca');
    }
}
