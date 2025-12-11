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
 * BIFinanceiroEmpresaController - Análise financeira por empresa
 *
 * Fornece dados financeiros (vendas, despesas, lucro, produtos mais vendidos)
 * filtrados pela empresa autenticada.
 */
class BIFinanceiroEmpresaController extends Controller
{
    /**
     * Retorna vendas mensais da empresa autenticada.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function vendasMensal(Request $request): JsonResponse
    {
        return $this->fetchBIData($request, 'vw_bi_emp_vendas_mensal', 'vendas-mensal');
    }

    /**
     * Retorna despesas mensais da empresa autenticada.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function despesasMensal(Request $request): JsonResponse
    {
        return $this->fetchBIData($request, 'vw_bi_emp_despesas_mensal', 'despesas-mensal');
    }

    /**
     * Retorna lucro mensal da empresa autenticada.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function lucroMensal(Request $request): JsonResponse
    {
        return $this->fetchBIData($request, 'vw_bi_emp_lucro_mensal', 'lucro-mensal');
    }

    /**
     * Retorna produtos mais vendidos da empresa autenticada.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function produtosMaisVendidos(Request $request): JsonResponse
    {
        return $this->fetchBIData($request, 'vw_bi_emp_produtos_mais_vendidos', 'produtos-mais-vendidos');
    }

    /**
     * Método auxiliar para buscar dados de BI com tratamento de erros.
     *
     * @param Request $request
     * @param string $viewName Nome da view no banco de dados
     * @param string $cachePrefix Prefixo da chave de cache
     * @return JsonResponse
     */
    private function fetchBIData(Request $request, string $viewName, string $cachePrefix): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id;

        if (empty($idEmpresa)) {
            return response()->json([
                'success' => false,
                'message' => 'Empresa não autenticada',
            ], 401);
        }

        $cacheKey = "bi:financeiro:{$cachePrefix}:{$idEmpresa}";

        try {
            $dados = Cache::remember($cacheKey, now()->addSeconds(60), function () use ($viewName, $idEmpresa) {
                return DB::table($viewName)
                    ->where('id_empresa', $idEmpresa)
                    ->get();
            });
        } catch (QueryException $e) {
            Log::error("Erro de consulta na view {$viewName}", [
                'id_empresa' => $idEmpresa,
                'view' => $viewName,
                'exception' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
            ]);

            $response = [
                'success' => false,
                'message' => "Erro ao consultar dados financeiros ({$viewName}).",
                'id_empresa' => $idEmpresa,
            ];
            if (config('app.debug')) {
                $response['error'] = $e->getMessage();
            }

            return response()->json($response, 503);
        } catch (\Throwable $e) {
            Log::error("Erro inesperado ao acessar {$viewName}", [
                'id_empresa' => $idEmpresa,
                'view' => $viewName,
                'exception' => $e->getMessage(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Erro interno ao acessar dados financeiros.',
            ], 500);
        }

        if ($dados->isEmpty()) {
            return response()->json([
                'success' => false,
                'message' => "Não existem registros de {$cachePrefix} para esta empresa",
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
