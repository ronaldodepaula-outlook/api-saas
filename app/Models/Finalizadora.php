<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Finalizadora extends Model
{
    use HasFactory;

    protected $table = 'tb_finalizadoras';
    protected $primaryKey = 'id_finalizadora';
    public $timestamps = true;

    protected $fillable = [
        'id_empresa',
        'codigo',
        'nome',
        'tipo',
        'ativo',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }
}
