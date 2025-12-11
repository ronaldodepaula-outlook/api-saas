<?php

namespace App\Http\Controllers\BI;

use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

/**
 * BISaaSController - Endpoints gerais de BI para indicadores SaaS
 *
 * Fornece informações agregadas sobre indicadores SaaS (sem filtro por empresa).
 */
class BISaaSController extends Controller
{
    /**
     * Retorna sumário geral de endpoints SaaS.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function index(Request $request): JsonResponse
    {
        return response()->json([
            'success' => true,
            'message' => 'BI SaaS - Endpoints disponíveis',
            'data' => [
                'endpoints' => [
                    'GET /api/bi/saas/indicadores' => 'Indicadores gerais do SaaS',
                ],
            ],
        ], 200);
    }
}
