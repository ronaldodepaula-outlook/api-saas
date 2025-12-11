<?php

namespace App\Http\Controllers;

use App\Models\Grupo;
use App\Models\Subgrupo;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Log;

class GrupoController extends Controller
{
    /**
     * GET /api/grupos
     * Lista todos os grupos da empresa autenticada.
     */
    public function index(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $grupos = Grupo::where('id_empresa', $idEmpresa)->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar grupos', ['id_empresa' => $idEmpresa, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao listar grupos'], 500);
        }

        return response()->json(['success' => true, 'data' => $grupos->values(), 'total' => $grupos->count()], 200);
    }

    /**
     * POST /api/grupos
     * Cria um novo grupo.
     */
    public function store(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        $data = $request->validate([
            'id_categoria' => 'required|integer',
            'nome'         => 'required|string|max:100',
            'descricao'    => 'nullable|string|max:500',
            'ativo'        => 'sometimes|boolean',
        ]);

        try {
            $grupo = Grupo::create(array_merge($data, ['id_empresa' => $idEmpresa, 'ativo' => $data['ativo'] ?? 1]));
        } catch (\Exception $e) {
            Log::error('Erro ao criar grupo', ['id_empresa' => $idEmpresa, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao criar grupo'], 500);
        }

        return response()->json(['success' => true, 'data' => $grupo], 201);
    }

    /**
     * GET /api/grupos/{id}
     * Exibe um grupo específico.
     */
    public function show(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $grupo = Grupo::where('id_empresa', $idEmpresa)->where('id_grupo', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar grupo', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao buscar grupo'], 500);
        }

        if (!$grupo) {
            return response()->json(['success' => false, 'message' => 'Grupo não encontrado para esta empresa'], 404);
        }

        return response()->json(['success' => true, 'data' => $grupo], 200);
    }

    /**
     * PUT/PATCH /api/grupos/{id}
     * Atualiza um grupo.
     */
    public function update(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $grupo = Grupo::where('id_empresa', $idEmpresa)->where('id_grupo', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar grupo para atualizar', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao atualizar grupo'], 500);
        }

        if (!$grupo) {
            return response()->json(['success' => false, 'message' => 'Grupo não encontrado para esta empresa'], 404);
        }

        $data = $request->validate([
            'id_categoria' => 'sometimes|required|integer',
            'nome'         => 'sometimes|required|string|max:100',
            'descricao'    => 'sometimes|nullable|string|max:500',
            'ativo'        => 'sometimes|boolean',
        ]);

        try {
            $grupo->update($data);
        } catch (\Exception $e) {
            Log::error('Erro ao atualizar grupo', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao atualizar grupo'], 500);
        }

        return response()->json(['success' => true, 'data' => $grupo], 200);
    }

    /**
     * DELETE /api/grupos/{id}
     * Remove um grupo.
     */
    public function destroy(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $grupo = Grupo::where('id_empresa', $idEmpresa)->where('id_grupo', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar grupo para deletar', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao deletar grupo'], 500);
        }

        if (!$grupo) {
            return response()->json(['success' => false, 'message' => 'Grupo não encontrado para esta empresa'], 404);
        }

        try {
            $grupo->delete();
        } catch (\Exception $e) {
            Log::error('Erro ao deletar grupo', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao deletar grupo'], 500);
        }

        return response()->json(['success' => true, 'message' => 'Grupo removido com sucesso'], 200);
    }

    /**
     * GET /api/grupos/{id}/subgrupos
     * Lista os subgrupos vinculados a um grupo (escopo por empresa).
     */
    public function listarSubgrupos(Request $request, $id_grupo): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $subgrupos = Subgrupo::where('id_empresa', $idEmpresa)
                ->where('id_grupo', $id_grupo)
                ->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar subgrupos do grupo', ['id_empresa' => $idEmpresa, 'id_grupo' => $id_grupo, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao listar subgrupos do grupo'], 500);
        }

        return response()->json(['success' => true, 'data' => $subgrupos->values(), 'total' => $subgrupos->count()], 200);
    }
}
