<?php

namespace App\Http\Controllers\BI;

use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/**
 * BIEstoqueController - Endpoints gerais de BI para estoque
 *
 * Fornece informações agregadas sobre estoque (sem filtro por empresa).
 */
class BIEstoqueController extends Controller
{
    /**
     * Retorna sumário geral de endpoints de estoque.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function index(Request $request): JsonResponse
    {
        return response()->json([
            'success' => true,
            'message' => 'BI Estoque - Endpoints disponíveis',
            'data' => [
                'endpoints' => [
                    'GET /api/bi/estoque/analitico' => 'Análise analítica de estoque por empresa',
                ],
            ],
        ], 200);
    }
}
