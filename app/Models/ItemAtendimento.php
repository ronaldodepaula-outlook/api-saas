<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ItemAtendimento extends Model
{
    use HasFactory;

    protected $table = 'tb_itens_atendimento';
    protected $primaryKey = 'id_item';
    public $timestamps = false;

    protected $fillable = [
        'id_empresa',
        'id_atendimento',
        'id_bateria',
        'quantidade',
        'valor_unitario',
        'valor_total',
    ];

    public function atendimento()
    {
        return $this->belongsTo(Atendimento::class, 'id_atendimento', 'id_atendimento');
    }

    public function bateria()
    {
        return $this->belongsTo(Bateria::class, 'id_bateria', 'id_bateria');
    }

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }
}
