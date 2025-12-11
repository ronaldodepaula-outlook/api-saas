<?php

namespace App\Http\Controllers;

use App\Models\Veiculo;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class VeiculoController extends Controller
{
    // GET /api/veiculos
    public function index(Request $request)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $veiculos = Veiculo::where('id_empresa', $idEmpresa)->get();
        return response()->json($veiculos->values());
    }

    // GET /api/veiculos/{id}
    public function show(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) return response()->json(['message' => 'Empresa não autenticada'], 401);

        $veiculo = Veiculo::where('id_empresa', $idEmpresa)->where('id_veiculo', $id)->first();
        if (!$veiculo) return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);

        return response()->json($veiculo);
    }

    // POST /api/veiculos
    public function store(Request $request)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) return response()->json(['message' => 'Empresa não autenticada'], 401);

        $data = $request->validate([
            'id_cliente' => 'required|integer',
            'placa'      => 'required|string|max:20',
            'modelo'     => 'nullable|string|max:120',
            'ano'        => 'nullable|integer',
            'cor'        => 'nullable|string|max:40',
        ]);

        try {
            $veiculo = Veiculo::create(array_merge($data, ['id_empresa' => $idEmpresa]));
        } catch (\Exception $e) {
            Log::error('Erro criando veiculo: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao criar veículo'], 500);
        }

        return response()->json($veiculo, 201);
    }

    // PUT/PATCH /api/veiculos/{id}
    public function update(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) return response()->json(['message' => 'Empresa não autenticada'], 401);

        $veiculo = Veiculo::where('id_empresa', $idEmpresa)->where('id_veiculo', $id)->first();
        if (!$veiculo) return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);

        $data = $request->validate([
            'placa'  => 'sometimes|required|string|max:20',
            'modelo' => 'sometimes|nullable|string|max:120',
            'ano'    => 'sometimes|nullable|integer',
            'cor'    => 'sometimes|nullable|string|max:40',
        ]);

        try {
            $veiculo->update($data);
        } catch (\Exception $e) {
            Log::error('Erro atualizando veiculo: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao atualizar veículo'], 500);
        }

        return response()->json($veiculo);
    }

    // DELETE /api/veiculos/{id}
    public function destroy(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) return response()->json(['message' => 'Empresa não autenticada'], 401);

        $veiculo = Veiculo::where('id_empresa', $idEmpresa)->where('id_veiculo', $id)->first();
        if (!$veiculo) return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);

        try {
            $veiculo->delete();
        } catch (\Exception $e) {
            Log::error('Erro removendo veiculo: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao remover veículo'], 500);
        }

        return response()->json(['message' => 'Veículo removido com sucesso']);
    }

    /**
     * GET /api/clientes/{id_cliente}/veiculos
     * Lista todos os veículos de um cliente específico dentro da empresa autenticada.
     *
     * @param Request $request
     * @param int $id_cliente
     * @return \Illuminate\Http\JsonResponse
     */
    public function listarPorCliente(Request $request, $id_cliente)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        if (!is_numeric($id_cliente)) {
            return response()->json(['success' => false, 'message' => 'id_cliente inválido'], 400);
        }

        try {
            $veiculos = Veiculo::where('id_empresa', $idEmpresa)
                ->where('id_cliente', (int) $id_cliente)
                ->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar veículos por cliente', ['exception' => $e->getMessage(), 'id_empresa' => $idEmpresa, 'id_cliente' => $id_cliente]);
            return response()->json(['success' => false, 'message' => 'Erro ao consultar veículos'], 500);
        }

        if ($veiculos->isEmpty()) {
            return response()->json(['success' => false, 'message' => 'Nenhum veículo encontrado para este cliente', 'id_cliente' => (int) $id_cliente], 404);
        }

        return response()->json(['success' => true, 'data' => $veiculos->values(), 'total' => $veiculos->count()], 200);
    }
}
