<?php

namespace App\Http\Controllers\BI;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Cache;
use Illuminate\Database\QueryException;
use Illuminate\Http\JsonResponse;

class BIDashboardEmpresaController extends Controller
{
    /**
     * Exibe o dashboard de indicadores para a empresa autenticada.
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function index(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;

        if (empty($idEmpresa)) {
            return response()->json([
                'success' => false,
                'message' => 'Empresa não autenticada',
            ], 401);
        }

        $cacheKey = "bi:empresa:{$idEmpresa}";

        try {
            $indicadores = Cache::remember($cacheKey, now()->addSeconds(30), function () use ($idEmpresa) {
                return DB::table('vw_bi_emp_indicadores_gerais')
                    ->where('id_empresa', $idEmpresa)
                    ->first();
            });
        } catch (QueryException $e) {
            Log::error('Erro de consulta na view BI', [
                'id_empresa' => $idEmpresa,
                'exception' => $e->getMessage(),
                'trace' => $e->getTraceAsString(),
            ]);

            $response = [
                'success' => false,
                'message' => 'Erro ao consultar dashboard. Verifique a view de indicadores.',
                'id_empresa' => $idEmpresa,
            ];

            if (config('app.debug')) {
                $response['error'] = $e->getMessage();
            }

            return response()->json($response, 503);
        } catch (\Throwable $e) {
            Log::error('Erro inesperado ao acessar dashboard BI', [
                'id_empresa' => $idEmpresa,
                'exception' => $e->getMessage(),
            ]);

            return response()->json([
                'success' => false,
                'message' => 'Erro interno ao acessar dashboard.',
            ], 500);
        }

        if (empty($indicadores)) {
            return response()->json([
                'success' => false,
                'message' => 'Não existem registros para esta empresa',
                'id_empresa' => $idEmpresa,
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $indicadores,
        ], 200);
    }
}
