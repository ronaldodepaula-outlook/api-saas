<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Empresa extends Model
{
    protected $table = 'tb_empresas';
    protected $primaryKey = 'id_empresa';
    public $timestamps = true;

    protected $fillable = [
        'razao_social',
        'nome_fantasia',
        'cnpj',
        'inscricao_estadual',
        'telefone',
        'email_contato',
        'endereco',
        'cidade',
        'estado',
        'cep',
        'status_conta',
        'data_ativacao',
        'data_cancelamento',
        'motivo_cancelamento',
        'ativo',
    ];

    public function assinaturas()
    {
        return $this->hasMany(AssinaturaEmpresa::class, 'id_empresa', 'id_empresa');
    }

    public function assinaturasAtivas()
    {
        return $this->assinaturas()->where('status', 'ativa');
    }
}
