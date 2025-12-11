<?php

namespace App\Http\Controllers\Sys;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SysFinanceiroController extends Controller
{
    // GET /api/sys/financeiro/receita-mensal
    public function receitaMensal()
    {
        // Usa view VW_BI_SYS_RECEITA_MENSAL
        $dados = DB::table('vw_bi_sys_receita_mensal')->get();
        return response()->json($dados);
    }

    // GET /api/sys/financeiro/mrr
    public function mrr()
    {
        // Usa view VW_BI_SYS_MRR
        $dados = DB::table('vw_bi_sys_mrr')->get();
        return response()->json($dados);
    }

    // GET /api/sys/financeiro/churn
    public function churn()
    {
        $dados = DB::table('vw_bi_sys_churn_rate')->get();
        return response()->json($dados);
    }

    // GET /api/sys/financeiro/faturamento?inicio=2025-01-01&fim=2025-01-31
    public function faturamentoPorPeriodo(Request $request)
    {
        $data = $request->validate([
            'inicio' => 'required|date',
            'fim'    => 'required|date|after_or_equal:inicio',
        ]);

        // Usa a procedure SP_SYS_FATURAMENTO_PERIODO
        $resultado = DB::select(
            'CALL SP_SYS_FATURAMENTO_PERIODO(?, ?)',
            [$data['inicio'], $data['fim']]
        );

        return response()->json($resultado);
    }
}
