<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Bateria extends Model
{
    use HasFactory;

    protected $table = 'tb_baterias';
    protected $primaryKey = 'id_bateria';
    public $timestamps = true;

    protected $fillable = [
        'id_empresa',
        'codigo',
        'modelo',
        'amperagem',
        'garantia_meses',
        'preco_venda',
        'preco_custo',
        'id_categoria',
        'id_grupo',
        'id_subgrupo',
        'ativo',
    ];

    public function empresa()
    {
        return $this->belongsTo(Empresa::class, 'id_empresa', 'id_empresa');
    }

    public function categoria()
    {
        return $this->belongsTo(Categoria::class, 'id_categoria', 'id_categoria');
    }

    public function grupo()
    {
        return $this->belongsTo(Grupo::class, 'id_grupo', 'id_grupo');
    }

    public function subgrupo()
    {
        return $this->belongsTo(Subgrupo::class, 'id_subgrupo', 'id_subgrupo');
    }
}
