<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class HistoricoLicenca extends Model
{
    protected $table = 'tb_historico_licenca';
    protected $primaryKey = 'id_historico';
    public $timestamps = false;

    protected $fillable = [
        'id_empresa',
        'id_assinatura',
        'status_anterior',
        'status_novo',
        'motivo',
        'alterado_por_sys_usuario',
        'data_alteracao',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }
}
