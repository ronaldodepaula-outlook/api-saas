<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Plano extends Model
{
    protected $table = 'tb_planos';
    protected $primaryKey = 'id_plano';
    public $timestamps = true;

    protected $fillable = [
        'nome_plano',
        'descricao',
        'valor_mensal',
        'limite_usuarios',
        'limite_lojas',
        'ativo',
    ];

    public function assinaturas()
    {
        return $this->hasMany(AssinaturaEmpresa::class, 'id_plano', 'id_plano');
    }
}
