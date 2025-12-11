<?php

namespace App\Http\Controllers\BI;

use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/**
 * BIFinanceiroController - Endpoints gerais de BI para financeiro
 *
 * Fornece informações agregadas sobre dados financeiros (sem filtro por empresa).
 */
class BIFinanceiroController extends Controller
{
    /**
     * Retorna sumário geral de endpoints financeiros.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function index(Request $request): JsonResponse
    {
        return response()->json([
            'success' => true,
            'message' => 'BI Financeiro - Endpoints disponíveis',
            'data' => [
                'endpoints' => [
                    'GET /api/bi/financeiro/vendas-mensal' => 'Vendas mensais por empresa',
                    'GET /api/bi/financeiro/despesas-mensal' => 'Despesas mensais por empresa',
                    'GET /api/bi/financeiro/lucro-mensal' => 'Lucro mensal por empresa',
                    'GET /api/bi/financeiro/produtos-mais-vendidos' => 'Produtos mais vendidos por empresa',
                ],
            ],
        ], 200);
    }
}
