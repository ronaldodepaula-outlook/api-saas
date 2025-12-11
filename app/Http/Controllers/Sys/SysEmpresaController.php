<?php

namespace App\Http\Controllers\Sys;

use App\Http\Controllers\Controller;
use App\Models\Empresa;
use App\Models\AssinaturaEmpresa;
use App\Models\CobrancaSaas;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class SysEmpresaController extends Controller
{
    // GET /api/sys/empresas
    public function index(Request $request)
    {
        $status = $request->query('status');

        $query = Empresa::query();

        if ($status) {
            $query->where('status_conta', $status);
        }

        $empresas = $query->paginate(20);

        return response()->json($empresas);
    }

    // GET /api/sys/empresas/{id}
    public function show($id)
    {
        $empresa = Empresa::with(['assinaturas.plano'])->findOrFail($id);
        return response()->json($empresa);
    }

    // POST /api/sys/empresas
    public function store(Request $request)
    {
        $data = $request->validate([
            'razao_social'   => 'required|string|max:200',
            'nome_fantasia'  => 'nullable|string|max:200',
            'cnpj'           => 'required|string|max:18|unique:TB_EMPRESAS,cnpj',
            'email_contato'  => 'required|email|max:150',
            'telefone'       => 'nullable|string|max:20',
            'cidade'         => 'nullable|string|max:120',
            'estado'         => 'nullable|string|max:2',
            'cep'            => 'nullable|string|max:10',
        ]);

        $empresa = Empresa::create($data);

        return response()->json($empresa, 201);
    }

    // PUT /api/sys/empresas/{id}
    public function update(Request $request, $id)
    {
        $empresa = Empresa::findOrFail($id);

        $data = $request->validate([
            'razao_social'   => 'sometimes|string|max:200',
            'nome_fantasia'  => 'sometimes|nullable|string|max:200',
            'email_contato'  => 'sometimes|email|max:150',
            'telefone'       => 'sometimes|nullable|string|max:20',
            'cidade'         => 'sometimes|nullable|string|max:120',
            'estado'         => 'sometimes|nullable|string|max:2',
            'cep'            => 'sometimes|nullable|string|max:10',
        ]);

        $empresa->update($data);

        return response()->json($empresa);
    }

    // PATCH /api/sys/empresas/{id}/status
    public function alterarStatus(Request $request, $id)
    {
        $empresa = Empresa::findOrFail($id);

        $data = $request->validate([
            'status_conta' => 'required|in:trial,ativa,inadimplente,suspensa,cancelada',
            'motivo'       => 'nullable|string|max:255',
        ]);

        $statusAnterior = $empresa->status_conta;

        $empresa->status_conta = $data['status_conta'];

        if ($data['status_conta'] === 'cancelada') {
            $empresa->data_cancelamento = now();
            $empresa->motivo_cancelamento = $data['motivo'] ?? null;
        }

        // 🔴 NÃO manipular usuários aqui!
        // Triggers TG_BLOQUEIO_EMPRESA / TG_REATIVAR_EMPRESA já cuidam
        $empresa->save();

        // Registrar histórico (regra de negócio de logging – não conflita com triggers)
        DB::table('tb_historico_licenca')->insert([
            'id_empresa'     => $empresa->id_empresa,
            'id_assinatura'  => optional($empresa->assinaturasAtivas()->first())->id_assinatura,
            'status_anterior'=> $statusAnterior,
            'status_novo'    => $empresa->status_conta,
            'motivo'         => $data['motivo'] ?? null,
            'alterado_por_sys_usuario' => auth()->user()->id_sys_usuario ?? null,
            'data_alteracao' => now(),
        ]);

        return response()->json([
            'message' => 'Status atualizado com sucesso.',
            'empresa' => $empresa
        ]);
    }

    // GET /api/sys/empresas/{id}/assinaturas
    public function listarAssinaturas($id)
    {
        $assinaturas = AssinaturaEmpresa::with('plano')
            ->where('id_empresa', $id)
            ->orderByDesc('data_inicio')
            ->get();

        return response()->json($assinaturas);
    }

    // GET /api/sys/empresas/{id}/cobrancas
    public function listarCobrancas($id)
    {
        $cobrancas = CobrancaSaas::with('pagamentos')
            ->where('id_empresa', $id)
            ->orderByDesc('data_vencimento')
            ->get();

        return response()->json($cobrancas);
    }
}
