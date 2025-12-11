<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Atendimento extends Model
{
    use HasFactory;

    protected $table = 'tb_atendimentos';
    protected $primaryKey = 'id_atendimento';
    public $timestamps = true;

    protected $fillable = [
        'id_empresa',
        'id_usuario',
        'id_cliente',
        'id_veiculo',
        'id_finalizadora',
        'data_atendimento',
        'status',
        'observacoes',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }

    public function usuario()
    {
        return $this->belongsTo(Usuario::class, 'id_usuario', 'id_usuario');
    }

    public function cliente()
    {
        return $this->belongsTo(Cliente::class, 'id_cliente', 'id_cliente');
    }

    public function veiculo()
    {
        return $this->belongsTo(Veiculo::class, 'id_veiculo', 'id_veiculo');
    }

    public function itens()
    {
        return $this->hasMany(ItemAtendimento::class, 'id_atendimento', 'id_atendimento');
    }
}
