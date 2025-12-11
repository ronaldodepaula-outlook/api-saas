<?php

namespace App\Http\Controllers;

use App\Models\ContaReceber;
use App\Models\ContaPagar;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class FinanceiroController extends Controller
{
    public function listarReceber(Request $request)
    {
        $status = $request->query('status'); // pendente, recebido, cancelado
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $query = ContaReceber::where('id_empresa', $idEmpresa);

        if ($status) {
            $query->where('status', $status);
        }

        return response()->json($query->orderBy('data_vencimento')->get()->values());
    }

    public function listarPagar(Request $request)
    {
        $status = $request->query('status');
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $query = ContaPagar::where('id_empresa', $idEmpresa);

        if ($status) {
            $query->where('status', $status);
        }

        return response()->json($query->orderBy('data_vencimento')->get()->values());
    }

    // marcar conta a receber como quitada
    public function receber(Request $request, $id)
    {
        $data = $request->validate([
            'data_recebimento' => 'required|date',
            'id_finalizadora'  => 'nullable|integer',
        ]);
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $conta = ContaReceber::where('id_empresa', $idEmpresa)
            ->where('id_conta_receber', $id)
            ->first();

        if (!$conta) {
            return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);
        }

        try {
            $conta->status = 'recebido';
            $conta->data_recebimento = $data['data_recebimento'];
            $conta->id_finalizadora = $data['id_finalizadora'] ?? $conta->id_finalizadora;
            $conta->save();
        } catch (\Exception $e) {
            Log::error('Erro ao marcar conta como recebida: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao atualizar conta'], 500);
        }

        // ⚠️ Trigger TG_FLUXO_CAIXA_RECEBIMENTO gera entrada no TB_FLUXO_CAIXA
        return response()->json($conta);
    }

    // marcar conta a pagar como paga
    public function pagar(Request $request, $id)
    {
        $data = $request->validate([
            'data_pagamento' => 'required|date',
            'id_finalizadora'=> 'nullable|integer',
        ]);
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $conta = ContaPagar::where('id_empresa', $idEmpresa)
            ->where('id_conta_pagar', $id)
            ->first();

        if (!$conta) {
            return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);
        }

        try {
            $conta->status = 'pago';
            $conta->data_pagamento = $data['data_pagamento'];
            $conta->id_finalizadora = $data['id_finalizadora'] ?? $conta->id_finalizadora;
            $conta->save();
        } catch (\Exception $e) {
            Log::error('Erro ao marcar conta como paga: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao atualizar conta'], 500);
        }

        // ⚠️ Trigger TG_FLUXO_CAIXA_PAGAMENTO gera saída no TB_FLUXO_CAIXA
        return response()->json($conta);
    }
}
