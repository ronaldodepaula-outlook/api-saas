<?php

namespace App\Http\Controllers;

use App\Models\FluxoCaixa;
use Illuminate\Http\Request;

class FluxoCaixaController extends Controller
{
    public function index(Request $request)
    {
        $tipo = $request->query('tipo'); // entrada/saida
        $inicio = $request->query('inicio');
        $fim = $request->query('fim');

        $query = FluxoCaixa::where('id_empresa', $request->auth_empresa_id);

        if ($tipo) {
            $query->where('tipo', $tipo);
        }

        if ($inicio && $fim) {
            $query->whereBetween('data_movimento', [$inicio, $fim]);
        }

        return response()->json($query->orderByDesc('data_movimento')->get());
    }
}
