<?php

namespace App\Http\Controllers\BI;

use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/**
 * BIVendasController - Endpoints gerais de BI para vendas
 *
 * Fornece informações agregadas sobre dados de vendas (sem filtro por empresa).
 */
class BIVendasController extends Controller
{
    /**
     * Retorna sumário geral de endpoints de vendas.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function index(Request $request): JsonResponse
    {
        return response()->json([
            'success' => true,
            'message' => 'BI Vendas - Endpoints disponíveis',
            'data' => [
                'endpoints' => [
                    'GET /api/bi/vendas/analise' => 'Análise de vendas por empresa',
                ],
            ],
        ], 200);
    }
}
