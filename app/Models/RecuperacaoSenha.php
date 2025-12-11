<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class RecuperacaoSenha extends Model
{
    protected $table = 'tb_recuperacao_senha';
    protected $primaryKey = 'id_recuperacao';
    public $timestamps = true;

    protected $fillable = [
        'tipo_usuario',
        'id_usuario',
        'email',
        'token',
        'expira_em',
        'usado',
    ];

    protected $casts = [
        'expira_em' => 'datetime',
        'usado'     => 'boolean',
    ];
}
