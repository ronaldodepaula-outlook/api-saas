<?php

namespace App\Http\Controllers\Sys;

use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\DB;

class SysDashboardController extends Controller
{
    // GET /api/sys/dashboard
    public function index()
    {
        // Bloco 1 – Visão geral (usa view VW_SYS_DASHBOARD que criamos lá atrás)
        $resumo = DB::table('vw_sys_dashboard')->first();

        // Bloco 2 – Empresas por status
        $empresasStatus = DB::table('tb_empresas')
            ->select('status_conta', DB::raw('COUNT(*) as total'))
            ->groupBy('status_conta')
            ->get();

        // Bloco 3 – Receita mensal (view BI)
        $receitaMensal = DB::table('vw_bi_sys_receita_mensal')->get();

        // Bloco 4 – MRR
        $mrr = DB::table('vw_bi_sys_mrr')->get();

        return response()->json([
            'resumo'          => $resumo,
            'empresas_status' => $empresasStatus,
            'receita_mensal'  => $receitaMensal,
            'mrr'             => $mrr,
        ]);
    }
}
