<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MovimentacaoEstoque extends Model
{
    use HasFactory;

    protected $table = 'tb_movimentacao_estoque';
    protected $primaryKey = 'id_movimentacao';
    public $timestamps = false;

    protected $fillable = [
        'id_empresa',
        'id_bateria',
        'id_usuario',
        'tipo',
        'origem',
        'quantidade',
        'valor_unitario',
        'id_referencia',
        'observacao',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }

    public function bateria()
    {
        return $this->belongsTo(Bateria::class, 'id_bateria', 'id_bateria');
    }

    public function usuario()
    {
        return $this->belongsTo(Usuario::class, 'id_usuario', 'id_usuario');
    }
}
