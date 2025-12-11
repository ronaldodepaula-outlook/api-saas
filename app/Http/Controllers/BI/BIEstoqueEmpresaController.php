<?php

namespace App\Http\Controllers\BI;

use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Log;
use Illuminate\Database\QueryException;

/**
 * BIEstoqueEmpresaController - Análise de estoque por empresa
 *
 * Fornece dados analíticos de estoque filtrados pela empresa autenticada.
 */
class BIEstoqueEmpresaController extends Controller
{
    /**
     * Retorna análise analítica de estoque da empresa autenticada.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function estoqueAnalitico(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id;

        if (empty($idEmpresa)) {
            return response()->json([
                'success' => false,
                'message' => 'Empresa não autenticada',
            ], 401);
        }

        $cacheKey = "bi:estoque:analitico:{$idEmpresa}";

        try {
            $dados = Cache::remember($cacheKey, now()->addSeconds(60), function () use ($idEmpresa) {
                return DB::table('vw_bi_emp_estoque_analitico')
                    ->where('id_empresa', $idEmpresa)
                    ->get();
            });
        } catch (QueryException $e) {
            Log::error('Erro de consulta na view de estoque analítico', [
                'id_empresa' => $idEmpresa,
                'exception' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
            ]);

            $response = [
                'success' => false,
                'message' => 'Erro ao consultar dados de estoque.',
                'id_empresa' => $idEmpresa,
            ];
            if (config('app.debug')) {
                $response['error'] = $e->getMessage();
            }

            return response()->json($response, 503);
        } catch (\Throwable $e) {
            Log::error('Erro inesperado ao acessar estoque analítico BI', [
                'id_empresa' => $idEmpresa,
                'exception' => $e->getMessage(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Erro interno ao acessar dados de estoque.',
            ], 500);
        }

        if ($dados->isEmpty()) {
            return response()->json([
                'success' => false,
                'message' => 'Não existem registros de estoque para esta empresa',
                'id_empresa' => $idEmpresa,
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $dados,
            'total' => $dados->count(),
        ], 200);
    }
}
