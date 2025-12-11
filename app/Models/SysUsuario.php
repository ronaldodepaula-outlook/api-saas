<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SysUsuario extends Model
{
    protected $table = 'tb_sys_usuarios';
    protected $primaryKey = 'id_sys_usuario';
    public $timestamps = true;

    protected $fillable = [
        'nome',
        'email',
        'senha',
        'perfil',
        'ativo',
    ];

    protected $hidden = [
        'senha',
    ];
}
