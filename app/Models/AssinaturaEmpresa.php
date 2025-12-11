<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AssinaturaEmpresa extends Model
{
    protected $table = 'tb_assinaturas_empresa';
    protected $primaryKey = 'id_assinatura';
    public $timestamps = true;

    protected $fillable = [
        'id_empresa',
        'id_plano',
        'data_inicio',
        'data_fim',
        'tipo_cobranca',
        'dia_cobranca',
        'status',
        'em_trial',
        'data_fim_trial',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }

    public function plano()
    {
        return $this->belongsTo(Plano::class, 'id_plano', 'id_plano');
    }

    public function cobrancas()
    {
        return $this->hasMany(CobrancaSaas::class, 'id_assinatura', 'id_assinatura');
    }
}
