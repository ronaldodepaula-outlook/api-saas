<?php

namespace App\Http\Controllers;

use App\Models\Finalizadora;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Log;

class FinalizadoraController extends Controller
{
    /**
     * GET /api/finalizadoras
     * Lista todas as finalizadoras da empresa autenticada.
     */
    public function index(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $finalizadoras = Finalizadora::where('id_empresa', $idEmpresa)
                ->orderBy('codigo')
                ->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar finalizadoras', ['id_empresa' => $idEmpresa, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao listar finalizadoras'], 500);
        }

        return response()->json(['success' => true, 'data' => $finalizadoras->values(), 'total' => $finalizadoras->count()], 200);
    }

    /**
     * POST /api/finalizadoras
     * Cria uma nova finalizadora.
     */
    public function store(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        $data = $request->validate([
            'codigo'    => 'required|integer|unique:tb_finalizadoras,codigo',
            'nome'      => 'required|string|max:120',
            'tipo'      => 'required|in:entrada,saida,ambos',
            'ativo'     => 'sometimes|boolean',
        ]);

        try {
            $finalizadora = Finalizadora::create(array_merge($data, [
                'id_empresa' => $idEmpresa,
                'ativo' => $data['ativo'] ?? 1
            ]));
        } catch (\Exception $e) {
            Log::error('Erro ao criar finalizadora', ['id_empresa' => $idEmpresa, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao criar finalizadora'], 500);
        }

        return response()->json(['success' => true, 'data' => $finalizadora], 201);
    }

    /**
     * GET /api/finalizadoras/{id}
     * Exibe uma finalizadora específica.
     */
    public function show(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $finalizadora = Finalizadora::where('id_empresa', $idEmpresa)
                ->where('id_finalizadora', $id)
                ->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar finalizadora', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao buscar finalizadora'], 500);
        }

        if (!$finalizadora) {
            return response()->json(['success' => false, 'message' => 'Finalizadora não encontrada para esta empresa'], 404);
        }

        return response()->json(['success' => true, 'data' => $finalizadora], 200);
    }

    /**
     * PUT/PATCH /api/finalizadoras/{id}
     * Atualiza uma finalizadora.
     */
    public function update(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $finalizadora = Finalizadora::where('id_empresa', $idEmpresa)
                ->where('id_finalizadora', $id)
                ->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar finalizadora para atualizar', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao atualizar finalizadora'], 500);
        }

        if (!$finalizadora) {
            return response()->json(['success' => false, 'message' => 'Finalizadora não encontrada para esta empresa'], 404);
        }

        $data = $request->validate([
            'codigo'    => 'sometimes|required|integer|unique:tb_finalizadoras,codigo,' . $id . ',id_finalizadora',
            'nome'      => 'sometimes|required|string|max:120',
            'tipo'      => 'sometimes|required|in:entrada,saida,ambos',
            'ativo'     => 'sometimes|boolean',
        ]);

        try {
            $finalizadora->update($data);
        } catch (\Exception $e) {
            Log::error('Erro ao atualizar finalizadora', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao atualizar finalizadora'], 500);
        }

        return response()->json(['success' => true, 'data' => $finalizadora], 200);
    }

    /**
     * DELETE /api/finalizadoras/{id}
     * Remove uma finalizadora.
     */
    public function destroy(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $finalizadora = Finalizadora::where('id_empresa', $idEmpresa)
                ->where('id_finalizadora', $id)
                ->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar finalizadora para deletar', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao deletar finalizadora'], 500);
        }

        if (!$finalizadora) {
            return response()->json(['success' => false, 'message' => 'Finalizadora não encontrada para esta empresa'], 404);
        }

        try {
            $finalizadora->delete();
        } catch (\Exception $e) {
            Log::error('Erro ao deletar finalizadora', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao deletar finalizadora'], 500);
        }

        return response()->json(['success' => true, 'message' => 'Finalizadora removida com sucesso'], 200);
    }
}
