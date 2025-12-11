<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Veiculo extends Model
{
    use HasFactory;

    protected $table = 'tb_veiculos';
    protected $primaryKey = 'id_veiculo';
    public $timestamps = true;

    protected $fillable = [
        'id_empresa',
        'id_cliente',
        'placa',
        'modelo',
        'marca',
        'ano',
    ];

    public function cliente()
    {
        return $this->belongsTo(Cliente::class, 'id_cliente', 'id_cliente');
    }

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }
}

