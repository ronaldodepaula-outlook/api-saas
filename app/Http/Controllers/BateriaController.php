<?php

namespace App\Http\Controllers;

use App\Models\Bateria;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class BateriaController extends Controller
{
    public function index(Request $request)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $baterias = Bateria::where('id_empresa', $idEmpresa)->get();
        return response()->json($baterias->values());
    }

    public function store(Request $request)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $data = $request->validate([
            'codigo'         => 'required|string|max:50',
            'modelo'         => 'required|string|max:150',
            'amperagem'      => 'required|integer',
            'garantia_meses' => 'required|integer',
            'preco_venda'    => 'required|numeric',
            'preco_custo'    => 'nullable|numeric',
            'id_categoria'   => 'nullable|integer',
            'id_grupo'       => 'nullable|integer',
            'id_subgrupo'    => 'nullable|integer',
        ]);

        $data['id_empresa'] = $idEmpresa;

        try {
            $bateria = Bateria::create($data);
        } catch (\Exception $e) {
            Log::error('Erro criando bateria: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao criar bateria'], 500);
        }

        return response()->json($bateria, 201);
    }

    public function show(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $bateria = Bateria::where('id_empresa', $idEmpresa)
            ->where('id_bateria', $id)
            ->first();

        if (!$bateria) {
            return response()->json(['message' => 'Bateria não encontrada para a empresa selecionada'], 404);
        }

        return response()->json($bateria);
    }

    public function update(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $bateria = Bateria::where('id_empresa', $idEmpresa)
            ->where('id_bateria', $id)
            ->first();

        if (!$bateria) {
            return response()->json(['message' => 'Bateria não encontrada para a empresa selecionada'], 404);
        }

        $data = $request->validate([
            'modelo'         => 'sometimes|string|max:150',
            'amperagem'      => 'sometimes|integer',
            'garantia_meses' => 'sometimes|integer',
            'preco_venda'    => 'sometimes|numeric',
            'preco_custo'    => 'sometimes|numeric',
            'id_categoria'   => 'sometimes|nullable|integer',
            'id_grupo'       => 'sometimes|nullable|integer',
            'id_subgrupo'    => 'sometimes|nullable|integer',
        ]);

        try {
            $bateria->update($data);
        } catch (\Exception $e) {
            Log::error('Erro atualizando bateria: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao atualizar bateria'], 500);
        }

        return response()->json($bateria);
    }

    public function destroy(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $bateria = Bateria::where('id_empresa', $idEmpresa)
            ->where('id_bateria', $id)
            ->first();

        if (!$bateria) {
            return response()->json(['message' => 'Bateria não encontrada para a empresa selecionada'], 404);
        }

        try {
            $bateria->delete();
        } catch (\Exception $e) {
            Log::error('Erro removendo bateria: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao remover bateria'], 500);
        }

        return response()->json(['message' => 'Bateria removida com sucesso']);
    }
}
