<?php

namespace App\Http\Controllers;

use App\Models\Atendimento;
use App\Models\ItemAtendimento;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;

class AtendimentoController extends Controller
{
    public function index(Request $request)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $atendimentos = Atendimento::with(['cliente','veiculo'])
            ->where('id_empresa', $idEmpresa)
            ->orderByDesc('data_atendimento')
            ->get();

        return response()->json($atendimentos->values());
    }

    // Criar atendimento + itens
    public function store(Request $request)
    {
        $data = $request->validate([
            'id_cliente'            => 'required|integer',
            'id_veiculo'            => 'nullable|integer',
            'id_finalizadora'       => 'nullable|integer',
            'data_atendimento'      => 'required|date_format:Y-m-d H:i:s',
            'observacoes'           => 'nullable|string',
            'itens'                 => 'required|array|min:1',
            'itens.*.id_bateria'    => 'required|integer',
            'itens.*.quantidade'    => 'required|integer|min:1',
            'itens.*.valor_unitario'=> 'required|numeric',
        ]);
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        return DB::transaction(function () use ($request, $data, $idEmpresa) {

            try {
                $atendimento = Atendimento::create([
                    'id_empresa'       => $idEmpresa,
                    'id_usuario'       => $request->auth_usuario_id,
                    'id_cliente'       => $data['id_cliente'],
                    'id_veiculo'       => $data['id_veiculo'] ?? null,
                    'id_finalizadora'  => $data['id_finalizadora'] ?? null,
                    'data_atendimento' => $data['data_atendimento'],
                    'status'           => 'concluido',
                    'observacoes'      => $data['observacoes'] ?? null,
                ]);

                foreach ($data['itens'] as $item) {
                    $valorTotal = $item['quantidade'] * $item['valor_unitario'];

                    ItemAtendimento::create([
                        'id_empresa'     => $idEmpresa,
                        'id_atendimento' => $atendimento->id_atendimento,
                        'id_bateria'     => $item['id_bateria'],
                        'quantidade'     => $item['quantidade'],
                        'valor_unitario' => $item['valor_unitario'],
                        'valor_total'    => $valorTotal,
                    ]);
                }

            } catch (\Exception $e) {
                Log::error('Erro criando atendimento: ' . $e->getMessage());
                throw $e;
            }

            return response()->json($atendimento->load('itens'), 201);
        });
    }

    public function show(Request $request, $id)
    {
        $idEmpresa = $request->auth_empresa_id ?? null;
        if (!$idEmpresa) {
            return response()->json(['message' => 'Empresa não autenticada'], 401);
        }

        $atendimento = Atendimento::with(['cliente', 'veiculo', 'itens.bateria'])
            ->where('id_empresa', $idEmpresa)
            ->where('id_atendimento', $id)
            ->first();

        if (!$atendimento) {
            return response()->json([
                'message' => 'Registro não existe para esta empresa',
                'id_empresa' => $idEmpresa
            ], 404);
        }

        // Montar resposta customizada
        $dados = $atendimento->toArray();
        if (!empty($dados['itens'])) {
            foreach ($dados['itens'] as $k => $item) {
                $bateria = $item['bateria'] ?? null;
                $garantiaRestante = null;
                if ($bateria && isset($bateria['garantia_meses']) && !empty($item['created_at'])) {
                    try {
                        $dataItem = new \DateTime($item['created_at']);
                        $dataAtual = new \DateTime();
                        $mesesGarantia = (int) $bateria['garantia_meses'];
                        $dataFimGarantia = (clone $dataItem)->modify("+{$mesesGarantia} months");
                        $intervalo = $dataAtual->diff($dataFimGarantia);
                        $expirada = $dataAtual > $dataFimGarantia;
                        $garantiaRestante = $expirada ? 0 : ($intervalo->y * 12 + $intervalo->m);
                    } catch (\Exception $e) {
                        $garantiaRestante = null;
                    }
                }
                // Adicionar detalhes importantes da bateria e garantia
                $dados['itens'][$k]['bateria'] = $bateria ? [
                    'id_bateria'      => $bateria['id_bateria'] ?? null,
                    'codigo'          => $bateria['codigo'] ?? null,
                    'modelo'          => $bateria['modelo'] ?? null,
                    'amperagem'       => $bateria['amperagem'] ?? null,
                    'garantia_meses'  => $bateria['garantia_meses'] ?? null,
                    'preco_venda'     => $bateria['preco_venda'] ?? null,
                    'preco_custo'     => $bateria['preco_custo'] ?? null,
                    'ativo'           => $bateria['ativo'] ?? null,
                ] : null;
                $dados['itens'][$k]['garantia_restante_meses'] = $garantiaRestante;
            }
        }

        return response()->json($dados);
    }

}
