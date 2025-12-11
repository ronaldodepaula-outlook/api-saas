<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class FluxoCaixa extends Model
{
    use HasFactory;

    protected $table = 'tb_fluxo_caixa';
    protected $primaryKey = 'id_fluxo';
    public $timestamps = false;

    protected $fillable = [
        'id_empresa',
        'tipo',
        'valor',
        'id_finalizadora',
        'origem',
        'referencia_id',
        'data_movimento',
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
