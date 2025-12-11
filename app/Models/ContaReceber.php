<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ContaReceber extends Model
{
    use HasFactory;

    protected $table = 'tb_contas_receber';
    protected $primaryKey = 'id_conta_receber';
    public $timestamps = true;

    protected $fillable = [
        'id_empresa',
        'id_atendimento',
        'id_cliente',
        'id_finalizadora',
        'valor',
        'data_vencimento',
        'data_recebimento',
        'status',
        'observacao',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }

    public function atendimento()
    {
        return $this->belongsTo(Atendimento::class, 'id_atendimento', 'id_atendimento');
    }

    public function cliente()
    {
        return $this->belongsTo(Cliente::class, 'id_cliente', 'id_cliente');
    }

    public function finalizadora()
    {
        return $this->belongsTo(Finalizadora::class, 'id_finalizadora', 'id_finalizadora');
    }
}
