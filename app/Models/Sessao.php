<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Sessao extends Model
{
    protected $table = 'tb_sessoes';
    protected $primaryKey = 'id_sessao';
    public $timestamps = false;

    protected $fillable = [
        'id_usuario',
        'id_empresa',
        'token',
        'ip',
        'device',
        'data_expiracao',
        'created_at',
    ];

    public function usuario()
    {
        return $this->belongsTo(Usuario::class, 'id_usuario', 'id_usuario');
    }
}
