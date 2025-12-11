<?php

namespace App\Http\Controllers;

use App\Models\Subgrupo;
use App\Models\Grupo;
use App\Models\Categoria;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Log;

class SubgrupoController extends Controller
{
    /**
     * GET /api/subgrupos
     * Lista todos os subgrupos da empresa autenticada.
     */
    public function index(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $subgrupos = Subgrupo::where('id_empresa', $idEmpresa)->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar subgrupos', ['id_empresa' => $idEmpresa, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao listar subgrupos'], 500);
        }

        return response()->json(['success' => true, 'data' => $subgrupos->values(), 'total' => $subgrupos->count()], 200);
    }

    /**
     * POST /api/subgrupos
     * Cria um novo subgrupo.
     */
    public function store(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        $data = $request->validate([
            'id_categoria' => 'required|integer',
            'id_grupo'     => 'required|integer',
            'nome'         => 'required|string|max:100',
            'descricao'    => 'nullable|string|max:500',
            'ativo'        => 'sometimes|boolean',
        ]);

        try {
            $subgrupo = Subgrupo::create(array_merge($data, ['id_empresa' => $idEmpresa, 'ativo' => $data['ativo'] ?? 1]));
        } catch (\Exception $e) {
            Log::error('Erro ao criar subgrupo', ['id_empresa' => $idEmpresa, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao criar subgrupo'], 500);
        }

        return response()->json(['success' => true, 'data' => $subgrupo], 201);
    }

    /**
     * GET /api/subgrupos/{id}
     * Exibe um subgrupo específico.
     */
    public function show(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $subgrupo = Subgrupo::where('id_empresa', $idEmpresa)->where('id_subgrupo', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar subgrupo', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao buscar subgrupo'], 500);
        }

        if (!$subgrupo) {
            return response()->json(['success' => false, 'message' => 'Subgrupo não encontrado para esta empresa'], 404);
        }

        return response()->json(['success' => true, 'data' => $subgrupo], 200);
    }

    /**
     * PUT/PATCH /api/subgrupos/{id}
     * Atualiza um subgrupo.
     */
    public function update(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $subgrupo = Subgrupo::where('id_empresa', $idEmpresa)->where('id_subgrupo', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar subgrupo para atualizar', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao atualizar subgrupo'], 500);
        }

        if (!$subgrupo) {
            return response()->json(['success' => false, 'message' => 'Subgrupo não encontrado para esta empresa'], 404);
        }

        $data = $request->validate([
            'id_categoria' => 'sometimes|required|integer',
            'id_grupo'     => 'sometimes|required|integer',
            'nome'         => 'sometimes|required|string|max:100',
            'descricao'    => 'sometimes|nullable|string|max:500',
            'ativo'        => 'sometimes|boolean',
        ]);

        try {
            $subgrupo->update($data);
        } catch (\Exception $e) {
            Log::error('Erro ao atualizar subgrupo', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao atualizar subgrupo'], 500);
        }

        return response()->json(['success' => true, 'data' => $subgrupo], 200);
    }

    /**
     * DELETE /api/subgrupos/{id}
     * Remove um subgrupo.
     */
    public function destroy(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $subgrupo = Subgrupo::where('id_empresa', $idEmpresa)->where('id_subgrupo', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar subgrupo para deletar', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao deletar subgrupo'], 500);
        }

        if (!$subgrupo) {
            return response()->json(['success' => false, 'message' => 'Subgrupo não encontrado para esta empresa'], 404);
        }

        try {
            $subgrupo->delete();
        } catch (\Exception $e) {
            Log::error('Erro ao deletar subgrupo', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao deletar subgrupo'], 500);
        }

        return response()->json(['success' => true, 'message' => 'Subgrupo removido com sucesso'], 200);
    }

    /**
     * GET /api/subgrupos/{id}/grupo
     * Retorna o grupo pai do subgrupo (escopo por empresa).
     */
    public function grupo(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $subgrupo = Subgrupo::where('id_empresa', $idEmpresa)->where('id_subgrupo', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar subgrupo para retornar grupo', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao buscar subgrupo'], 500);
        }

        if (!$subgrupo) {
            return response()->json(['success' => false, 'message' => 'Subgrupo não encontrado para esta empresa'], 404);
        }

        try {
            $grupo = Grupo::where('id_empresa', $idEmpresa)->where('id_grupo', $subgrupo->id_grupo)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar grupo do subgrupo', ['id_empresa' => $idEmpresa, 'id_subgrupo' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao buscar grupo do subgrupo'], 500);
        }

        if (!$grupo) {
            return response()->json(['success' => false, 'message' => 'Grupo não encontrado para esta empresa'], 404);
        }

        return response()->json(['success' => true, 'data' => $grupo], 200);
    }

    /**
     * GET /api/subgrupos/{id}/categoria
     * Retorna a categoria pai do subgrupo (escopo por empresa).
     */
    public function categoria(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $subgrupo = Subgrupo::where('id_empresa', $idEmpresa)->where('id_subgrupo', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar subgrupo para retornar categoria', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao buscar subgrupo'], 500);
        }

        if (!$subgrupo) {
            return response()->json(['success' => false, 'message' => 'Subgrupo não encontrado para esta empresa'], 404);
        }

        try {
            $categoria = Categoria::where('id_empresa', $idEmpresa)->where('id_categoria', $subgrupo->id_categoria)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar categoria do subgrupo', ['id_empresa' => $idEmpresa, 'id_subgrupo' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao buscar categoria do subgrupo'], 500);
        }

        if (!$categoria) {
            return response()->json(['success' => false, 'message' => 'Categoria não encontrada para esta empresa'], 404);
        }

        return response()->json(['success' => true, 'data' => $categoria], 200);
    }
}
