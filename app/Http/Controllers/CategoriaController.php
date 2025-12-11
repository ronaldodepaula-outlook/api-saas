<?php

namespace App\Http\Controllers;

use App\Models\Categoria;
use App\Models\Grupo;
use App\Models\Subgrupo;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Log;

class CategoriaController extends Controller
{
    /**
     * GET /api/categorias
     * Lista todas as categorias da empresa autenticada.
     */
    public function index(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $categorias = Categoria::where('id_empresa', $idEmpresa)->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar categorias', ['id_empresa' => $idEmpresa, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao listar categorias'], 500);
        }

        return response()->json(['success' => true, 'data' => $categorias->values(), 'total' => $categorias->count()], 200);
    }

    /**
     * POST /api/categorias
     * Cria uma nova categoria.
     */
    public function store(Request $request): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        $data = $request->validate([
            'nome'      => 'required|string|max:100',
            'descricao' => 'nullable|string|max:500',
            'ativo'     => 'sometimes|boolean',
        ]);

        try {
            $categoria = Categoria::create(array_merge($data, ['id_empresa' => $idEmpresa, 'ativo' => $data['ativo'] ?? 1]));
        } catch (\Exception $e) {
            Log::error('Erro ao criar categoria', ['id_empresa' => $idEmpresa, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao criar categoria'], 500);
        }

        return response()->json(['success' => true, 'data' => $categoria], 201);
    }

    /**
     * GET /api/categorias/{id}
     * Exibe uma categoria específica.
     */
    public function show(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $categoria = Categoria::where('id_empresa', $idEmpresa)->where('id_categoria', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar categoria', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao buscar categoria'], 500);
        }

        if (!$categoria) {
            return response()->json(['success' => false, 'message' => 'Categoria não encontrada para esta empresa'], 404);
        }

        return response()->json(['success' => true, 'data' => $categoria], 200);
    }

    /**
     * PUT/PATCH /api/categorias/{id}
     * Atualiza uma categoria.
     */
    public function update(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $categoria = Categoria::where('id_empresa', $idEmpresa)->where('id_categoria', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar categoria para atualizar', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao atualizar categoria'], 500);
        }

        if (!$categoria) {
            return response()->json(['success' => false, 'message' => 'Categoria não encontrada para esta empresa'], 404);
        }

        $data = $request->validate([
            'nome'      => 'sometimes|required|string|max:100',
            'descricao' => 'sometimes|nullable|string|max:500',
            'ativo'     => 'sometimes|boolean',
        ]);

        try {
            $categoria->update($data);
        } catch (\Exception $e) {
            Log::error('Erro ao atualizar categoria', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao atualizar categoria'], 500);
        }

        return response()->json(['success' => true, 'data' => $categoria], 200);
    }

    /**
     * DELETE /api/categorias/{id}
     * Remove uma categoria.
     */
    public function destroy(Request $request, $id): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $categoria = Categoria::where('id_empresa', $idEmpresa)->where('id_categoria', $id)->first();
        } catch (\Exception $e) {
            Log::error('Erro ao buscar categoria para deletar', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao deletar categoria'], 500);
        }

        if (!$categoria) {
            return response()->json(['success' => false, 'message' => 'Categoria não encontrada para esta empresa'], 404);
        }

        try {
            $categoria->delete();
        } catch (\Exception $e) {
            Log::error('Erro ao deletar categoria', ['id_empresa' => $idEmpresa, 'id' => $id, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao deletar categoria'], 500);
        }

        return response()->json(['success' => true, 'message' => 'Categoria removida com sucesso'], 200);
    }

    /**
     * GET /api/categorias/{id}/grupos
     * Lista os grupos vinculados a uma categoria (escopo por empresa).
     */
    public function listarGrupos(Request $request, $id_categoria): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $grupos = Grupo::where('id_empresa', $idEmpresa)
                ->where('id_categoria', $id_categoria)
                ->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar grupos da categoria', ['id_empresa' => $idEmpresa, 'id_categoria' => $id_categoria, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao listar grupos da categoria'], 500);
        }

        return response()->json(['success' => true, 'data' => $grupos->values(), 'total' => $grupos->count()], 200);
    }

    /**
     * GET /api/categorias/{id}/subgrupos
     * Lista os subgrupos vinculados a uma categoria (escopo por empresa).
     */
    public function listarSubgrupos(Request $request, $id_categoria): JsonResponse
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            $subgrupos = Subgrupo::where('id_empresa', $idEmpresa)
                ->where('id_categoria', $id_categoria)
                ->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar subgrupos da categoria', ['id_empresa' => $idEmpresa, 'id_categoria' => $id_categoria, 'exception' => $e->getMessage()]);
            return response()->json(['success' => false, 'message' => 'Erro ao listar subgrupos da categoria'], 500);
        }

        return response()->json(['success' => true, 'data' => $subgrupos->values(), 'total' => $subgrupos->count()], 200);
    }
}
