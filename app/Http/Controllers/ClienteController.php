<?php

namespace App\Http\Controllers;

use App\Models\Cliente;
use App\Models\Veiculo;
use App\Models\Atendimento;
use App\Models\ItemAtendimento;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class ClienteController extends Controller
{
    // GET /api/clientes
    // Retorna lista de clientes da empresa autenticada
    public function index(Request $request)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $clientes = Cliente::where('id_empresa', $idEmpresa)->get();
        // Retornar array vazio quando não houver registros
        return response()->json($clientes->values());
    }

    // GET /api/clientes/{id}/dashboard
    // Retorna dashboard detalhado do cliente: detalhes, veículos, atendimentos, totais, garantias e sugestões/flags
    public function dashboard(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $cliente = Cliente::where('id_cliente', $id)
            ->where('id_empresa', $idEmpresa)
            ->first();

        if (!$cliente) {
            return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);
        }

        // Veículos do cliente
        $veiculos = Veiculo::where('id_empresa', $idEmpresa)
            ->where('id_cliente', $cliente->id_cliente)
            ->get();

        // Atendimentos (vendas / ordens) do cliente com itens
        $atendimentos = Atendimento::with(['itens.bateria'])
            ->where('id_empresa', $idEmpresa)
            ->where('id_cliente', $cliente->id_cliente)
            ->orderBy('data_atendimento', 'desc')
            ->get();

        $totalAtendimentos = $atendimentos->count();

        // Totais financeiros e por veículo
        $totalRevenue = 0.0;
        $perVehicle = [];

        foreach ($atendimentos as $att) {
            $attTotal = 0.0;
            foreach ($att->itens as $item) {
                $valor = floatval(str_replace(',', '.', (string)$item->valor_total));
                $attTotal += $valor;
            }
            $totalRevenue += $attTotal;

            $vid = $att->id_veiculo ?: 'sem_veiculo';
            if (!isset($perVehicle[$vid])) {
                $perVehicle[$vid] = ['id_veiculo' => $att->id_veiculo, 'placa' => $att->veiculo->placa ?? null, 'count' => 0, 'total' => 0.0];
            }
            $perVehicle[$vid]['count'] += 1;
            $perVehicle[$vid]['total'] += $attTotal;
        }

        // Garantias: verificar itens vendidos com dados de bateria
        $warrantyItems = [];
        $now = Carbon::now();

        foreach ($atendimentos as $att) {
            $purchaseDate = $att->data_atendimento ? Carbon::parse($att->data_atendimento) : null;
            foreach ($att->itens as $item) {
                $bat = $item->bateria;
                if (!$bat) continue;

                $garantiaMeses = intval($bat->garantia_meses ?? 0);
                $warrantyEnd = $purchaseDate ? $purchaseDate->copy()->addMonths($garantiaMeses) : null;
                $daysRemaining = $warrantyEnd ? $now->diffInDays($warrantyEnd, false) : null; // negative if expired

                $status = 'sem_garantia';
                if ($garantiaMeses > 0 && $warrantyEnd) {
                    if ($daysRemaining < 0) {
                        $status = 'expirada';
                    } elseif ($daysRemaining <= 30) {
                        $status = 'proxima_expirar';
                    } else {
                        $status = 'vigente';
                    }
                }

                $warrantyItems[] = [
                    'id_item' => $item->id_item,
                    'id_bateria' => $bat->id_bateria,
                    'codigo' => $bat->codigo,
                    'modelo' => $bat->modelo,
                    'garantia_meses' => $garantiaMeses,
                    'purchase_date' => $purchaseDate?->toDateTimeString(),
                    'warranty_end' => $warrantyEnd?->toDateTimeString(),
                    'days_remaining' => $daysRemaining,
                    'status' => $status,
                    'id_atendimento' => $att->id_atendimento,
                ];
            }
        }

        // Estatísticas rápidas
        $lastPurchase = $atendimentos->first();
        $lastPurchaseDate = $lastPurchase && $lastPurchase->data_atendimento ? Carbon::parse($lastPurchase->data_atendimento) : null;
        $daysSinceLast = $lastPurchaseDate ? $now->diffInDays($lastPurchaseDate) : null;

        // Customer status rules (modelo de mercado simples)
        $statusCliente = 'lead';
        if ($totalAtendimentos === 0) {
            $statusCliente = 'lead';
        } else {
            if ($daysSinceLast !== null && $daysSinceLast <= 30) $statusCliente = 'ativo';
            elseif ($daysSinceLast !== null && $daysSinceLast <= 180) $statusCliente = 'dormant';
            else $statusCliente = 'at_risk';
        }

        // Notificações / recomendações
        $notifications = [];
        $expiring = array_filter($warrantyItems, fn($w) => $w['status'] === 'proxima_expirar');
        $expired = array_filter($warrantyItems, fn($w) => $w['status'] === 'expirada');

        if (count($expiring) > 0) {
            $notifications[] = ['type' => 'warranty_expiring', 'message' => 'Itens com garantia próxima do vencimento', 'count' => count($expiring)];
        }
        if (count($expired) > 0) {
            $notifications[] = ['type' => 'warranty_expired', 'message' => 'Itens com garantia expirada', 'count' => count($expired)];
        }
        if ($statusCliente === 'at_risk') {
            $notifications[] = ['type' => 'reengagement', 'message' => 'Cliente sem compras recentes — sugerir campanha de reengajamento'];
        }

        // Montar resposta
        $response = [
            'cliente' => $cliente,
            'summary' => [
                'veiculos_count' => $veiculos->count(),
                'atendimentos_count' => $totalAtendimentos,
                'total_revenue' => number_format($totalRevenue, 2, '.', ''),
                'last_purchase_date' => $lastPurchaseDate?->toDateTimeString(),
                'days_since_last_purchase' => $daysSinceLast,
                'status' => $statusCliente,
            ],
            'veiculos' => $veiculos,
            'atendimentos' => $atendimentos,
            'per_vehicle' => array_values($perVehicle),
            'warranty_items' => $warrantyItems,
            'notifications' => $notifications,
        ];

        return response()->json($response);
    }

    // GET /api/clientes/{id}
    public function show(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $cliente = Cliente::where('id_cliente', $id)
            ->where('id_empresa', $idEmpresa)
            ->first();

        if (!$cliente) {
            return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);
        }

        return response()->json($cliente);
    }

    // POST /api/clientes
    public function store(Request $request)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $data = $request->validate([
            'nome'      => 'required|string|max:150',
            'documento' => 'nullable|string|max:30',
            'telefone'  => 'nullable|string|max:20',
            'email'     => 'nullable|email|max:150',
            'endereco'  => 'nullable|string|max:200',
            'cidade'    => 'nullable|string|max:80',
            'estado'    => 'nullable|string|max:2',
            'cep'       => 'nullable|string|max:10',
        ]);

        try {
            $cliente = Cliente::create(array_merge($data, ['id_empresa' => $idEmpresa, 'ativo' => 1]));
        } catch (\Exception $e) {
            Log::error('Erro criando cliente: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao criar cliente'], 500);
        }

        return response()->json($cliente, 201);
    }

    // PUT/PATCH /api/clientes/{id}
    public function update(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $cliente = Cliente::where('id_cliente', $id)
            ->where('id_empresa', $idEmpresa)
            ->first();

        if (!$cliente) {
            return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);
        }

        $data = $request->validate([
            'nome'      => 'sometimes|required|string|max:150',
            'documento' => 'sometimes|nullable|string|max:30',
            'telefone'  => 'sometimes|nullable|string|max:20',
            'email'     => 'sometimes|nullable|email|max:150',
            'endereco'  => 'sometimes|nullable|string|max:200',
            'cidade'    => 'sometimes|nullable|string|max:80',
            'estado'    => 'sometimes|nullable|string|max:2',
            'cep'       => 'sometimes|nullable|string|max:10',
            'ativo'     => 'sometimes|boolean',
        ]);

        try {
            $cliente->update($data);
        } catch (\Exception $e) {
            Log::error('Erro atualizando cliente: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao atualizar cliente'], 500);
        }

        return response()->json($cliente);
    }

    // DELETE /api/clientes/{id}
    public function destroy(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $cliente = Cliente::where('id_cliente', $id)
            ->where('id_empresa', $idEmpresa)
            ->first();

        if (!$cliente) {
            return response()->json(['message' => 'Registro não encontrado para a empresa selecionada'], 404);
        }

        try {
            $cliente->delete();
        } catch (\Exception $e) {
            Log::error('Erro removendo cliente: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao remover cliente'], 500);
        }

        return response()->json(['message' => 'Cliente removido com sucesso']);
    }
}
