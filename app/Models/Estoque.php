<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Estoque extends Model
{
    use HasFactory;

    protected $table = 'tb_estoque';
    protected $primaryKey = 'id_estoque';
    public $timestamps = true;

    protected $fillable = [
        'id_empresa',
        'id_bateria',
        'quantidade_atual',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }

    public function bateria()
    {
        return $this->belongsTo(Bateria::class, 'id_bateria', 'id_bateria');
    }
}
