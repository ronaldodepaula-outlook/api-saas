<?php

namespace App\Http\Controllers;

use App\Models\Estoque;
use App\Models\MovimentacaoEstoque;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class EstoqueController extends Controller
{
    public function index(Request $request)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $estoques = Estoque::with('bateria')
            ->where('id_empresa', $idEmpresa)
            ->get();

        return response()->json($estoques->values());
    }

    // Registrar movimentação manual (ex: ajuste, entrada extra etc.)
    public function movimentar(Request $request)
    {
        $data = $request->validate([
            'id_bateria'    => 'required|integer',
            'tipo'          => 'required|in:entrada,saida',
            'origem'        => 'required|in:compra,venda,garantia,ajuste',
            'quantidade'    => 'required|integer|min:1',
            'valor_unitario'=> 'nullable|numeric',
            'observacao'    => 'nullable|string|max:255',
        ]);
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        try {
            $mov = MovimentacaoEstoque::create([
                'id_empresa'    => $idEmpresa,
                'id_bateria'    => $data['id_bateria'],
                'id_usuario'    => $request->auth_usuario_id,
                'tipo'          => $data['tipo'],
                'origem'        => $data['origem'],
                'quantidade'    => $data['quantidade'],
                'valor_unitario'=> $data['valor_unitario'] ?? null,
                'id_referencia' => null,
                'observacao'    => $data['observacao'] ?? null,
            ]);
        } catch (\Exception $e) {
            Log::error('Erro ao registrar movimentação: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao registrar movimentação'], 500);
        }

        // ⚠️ Quem atualiza TB_ESTOQUE é a trigger, não o controller.
        return response()->json($mov, 201);
    }

    /**
     * GET /api/estoque/{id_bateria}/movimentacoes
     * Lista movimentações de uma bateria específica.
     * Escopo: empresa autenticada do usuário.
     */
    public function listarMovimentacoes(Request $request, $id_bateria)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['success' => false, 'message' => 'Empresa não autenticada'], 401);
        }

        try {
            // Incluir dados relacionados (empresa, bateria, usuário)
            $movimentacoes = MovimentacaoEstoque::with(['empresa', 'bateria', 'usuario'])
                ->where('id_empresa', $idEmpresa)
                ->where('id_bateria', $id_bateria)
                ->orderByDesc('created_at')
                ->get();
        } catch (\Exception $e) {
            Log::error('Erro ao listar movimentações', [
                'id_empresa' => $idEmpresa,
                'id_bateria' => $id_bateria,
                'exception' => $e->getMessage(),
            ]);
            return response()->json(['success' => false, 'message' => 'Erro ao listar movimentações'], 500);
        }

        if ($movimentacoes->isEmpty()) {
            return response()->json([
                'success' => true,
                'data' => [],
                'message' => 'Nenhuma movimentação encontrada para esta bateria',
                'total' => 0,
            ], 200);
        }

        return response()->json([
            'success' => true,
            'data' => $movimentacoes,
            'total' => $movimentacoes->count(),
        ], 200);
    }
}
