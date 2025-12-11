<?php

namespace App\Http\Controllers;

use App\Models\Usuario;
use App\Models\Sessao;
use App\Models\Empresa;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Log;
use Illuminate\Validation\ValidationException;
use Illuminate\Support\Facades\Validator;

class AuthEmpresaController extends Controller
{

    /* -------------------------------------------------------------------------
        NOVO MÉTODO
        POST /api/auth/register-empresa   (Rota PÚBLICA)
        Cria empresa + usuário administrador + sessão + token
    ------------------------------------------------------------------------- */
    public function registerEmpresa(Request $request)
    {
        // Decodificar corpo bruto (mais robusto em alguns ambientes/clients)
        $raw = json_decode($request->getContent(), true) ?: [];
        $empresaInput = $raw['empresa'] ?? $request->input('empresa', []);
        $usuarioInput = $raw['usuario'] ?? $request->input('usuario', []);

        // Normalizar: aceitar tanto 'cnpj' quanto 'documento' no payload e garantir chave 'cnpj'
        if (isset($empresaInput['documento']) && !isset($empresaInput['cnpj'])) {
            $empresaInput['cnpj'] = $empresaInput['documento'];
        }

        // Validar separadamente para evitar problemas com dot-notation em JSON
        $empresaRules = [
            'nome_fantasia' => 'required|string|max:150',
            'razao_social'  => 'required|string|max:200',
            'cnpj'          => 'required|string|max:18', // CPF ou CNPJ
            'email'         => 'required|email|max:180',
            'telefone'      => 'required|string|max:20',
            'cep'           => 'required|string|max:9',
            'endereco'      => 'required|string|max:200',
            'numero'        => 'required|string|max:20',
            'cidade'        => 'required|string|max:80',
            'estado'        => 'required|string|max:2',
        ];

        $usuarioRules = [
            'nome'  => 'required|string|max:120',
            'email' => 'required|email|max:150',
            'senha' => 'required|string|min:6|confirmed'
        ];

        $vEmpresa = Validator::make($empresaInput, $empresaRules);
        $vUsuario = Validator::make($usuarioInput, $usuarioRules);

        $errors = [];
        if ($vEmpresa->fails()) {
            foreach ($vEmpresa->errors()->messages() as $k => $v) {
                $errors["empresa.$k"] = $v;
            }
        }
        if ($vUsuario->fails()) {
            foreach ($vUsuario->errors()->messages() as $k => $v) {
                $errors["usuario.$k"] = $v;
            }
        }

        if (!empty($errors)) {
            Log::debug('Validation failed registerEmpresa', $errors);
            return response()->json(['errors' => $errors], 422);
        }

        // Replace request empresa and usuario with normalized arrays for later use
        $request->merge(['empresa' => $empresaInput, 'usuario' => $usuarioInput]);

        DB::beginTransaction();

        try {

            // Impedir duplicidade
                if (Empresa::where('cnpj', $request->empresa['cnpj'])->exists()) {
                    return response()->json(['message' => 'Documento/CNPJ já cadastrado'], 409);
            }

            if (Usuario::where('email', $request->usuario['email'])->exists()) {
                return response()->json(['message' => 'E-mail já cadastrado'], 409);
            }

            /* --------------------------
               1) Criar empresa
            --------------------------- */
            $empresa = Empresa::create([
                "nome_fantasia" => $request->empresa["nome_fantasia"],
                "razao_social"  => $request->empresa["razao_social"],
                "cnpj"          => $request->empresa["cnpj"],
                "email_contato" => $request->empresa["email"],
                "telefone"      => $request->empresa["telefone"],
                "cep"           => $request->empresa["cep"],
                "endereco"      => $request->empresa["endereco"],
                "numero"        => $request->empresa["numero"],
                "cidade"        => $request->empresa["cidade"],
                "estado"        => $request->empresa["estado"],
                "status_conta"  => "trial"
            ]);

            /* -----------------------------------------
               2) Criar usuário administrador (owner)
            ------------------------------------------ */
            $usuario = Usuario::create([
                'id_empresa' => $empresa->id_empresa,
                'nome'       => $request->usuario['nome'],
                'email'      => $request->usuario['email'],
                'senha'      => Hash::make($request->usuario['senha']),
                'perfil'     => 'owner',
                'ativo'      => 1
            ]);

            /* --------------------------
                3) Criar sessão + token
            --------------------------- */
            $token = Str::uuid()->toString();

            Sessao::create([
                "id_usuario"    => $usuario->id_usuario,
                "id_empresa"    => $empresa->id_empresa,
                "token"         => $token,
                "ip"            => $request->ip(),
                "device"        => "registro_publico",
                "data_expiracao"=> now()->addHours(8),
                "created_at"    => now()
            ]);

            DB::commit();

            return response()->json([
                "message" => "Empresa criada com sucesso",
                "empresa" => $empresa,
                "usuario" => [
                    "id"    => $usuario->id_usuario,
                    "nome"  => $usuario->nome,
                    "email" => $usuario->email,
                    "perfil"=> "owner"
                ],
                "token" => $token
            ], 201);

        } catch (\Exception $e) {
            DB::rollback();
            return response()->json([
                "message" => "Erro ao registrar empresa",
                "erro"    => $e->getMessage()
            ], 500);
        }
    }

    /* -------------------------------------------------------------------------
        LOGIN
    ------------------------------------------------------------------------- */
    public function login(Request $request)
    {
        // Validar apenas email e senha; id_empresa e device serão determinados automaticamente
        $data = $request->validate([
            'email'  => 'required|email',
            'senha'  => 'required|string',
        ]);

        // Procurar usuário ativo pelo email (id_empresa será obtido do próprio registro do usuário)
        $usuario = Usuario::where('email', $data['email'])
            ->where('ativo', 1)
            ->first();

        if (!$usuario || !Hash::check($data['senha'], $usuario->senha)) {
            return response()->json(['message' => 'Credenciais inválidas'], 401);
        }

        // Determinar device automaticamente a partir do header User-Agent
        $userAgent = $request->header('User-Agent', '');
        $device = 'desconhecido';
        if (!empty($userAgent)) {
            $ua = strtolower($userAgent);
            if (strpos($ua, 'postman') !== false) {
                $device = 'postman';
            } elseif (strpos($ua, 'curl') !== false) {
                $device = 'curl';
            } elseif (strpos($ua, 'mozilla') !== false || strpos($ua, 'chrome') !== false || strpos($ua, 'safari') !== false) {
                $device = 'browser';
            } else {
                // fallback to the raw user agent when unknown
                $device = $userAgent;
            }
        }

        $token = Str::uuid()->toString();

        Sessao::create([
            'id_usuario'    => $usuario->id_usuario,
            'id_empresa'    => $usuario->id_empresa,
            'token'         => $token,
            'ip'            => $request->ip(),
            'device'        => $device,
            'data_expiracao'=> now()->addHours(8),
        ]);

        return response()->json([
            'token' => $token,
            'usuario' => [
                'id'         => $usuario->id_usuario,
                'nome'       => $usuario->nome,
                'email'      => $usuario->email,
                'perfil'     => $usuario->perfil,
                'id_empresa' => $usuario->id_empresa,
            ]
        ]);
    }

    /* -------------------------------------------------------------------------
        LOGOUT
    ------------------------------------------------------------------------- */
    public function logout(Request $request)
    {
        $token = $request->header('Authorization');
        if ($token) {
            $token = str_replace('Bearer ', '', $token);
            Sessao::where('token', $token)->delete();
        }

        return response()->json(['message' => 'Logout realizado com sucesso']);
    }

    /* -------------------------------------------------------------------------
        RETORNA USUÁRIO AUTENTICADO
    ------------------------------------------------------------------------- */
    public function me(Request $request)
    {
        $usuario = Usuario::findOrFail($request->auth_usuario_id);
        return response()->json($usuario);
    }

    /* -------------------------------------------------------------------------
        ALTERAR SENHA
    ------------------------------------------------------------------------- */
    public function alterarSenha(Request $request)
    {
        $data = $request->validate([
            'senha_atual' => 'required|string|min:6',
            'nova_senha'  => 'required|string|min:6|confirmed'
        ]);

        $usuario = Usuario::findOrFail($request->auth_usuario_id);

        if (!Hash::check($data['senha_atual'], $usuario->senha)) {
            return response()->json(['message' => 'Senha atual incorreta'], 401);
        }

        $usuario->senha = Hash::make($data['nova_senha']);
        $usuario->save();

        return response()->json(['message' => 'Senha alterada com sucesso']);
    }

    /* -------------------------------------------------------------------------
        CRIAR USUÁRIOS INTERNOS (apenas owner/admin)
    ------------------------------------------------------------------------- */
    public function criarUsuario(Request $request)
    {
        $usuarioLogado = Usuario::findOrFail($request->auth_usuario_id);

        if (!in_array($usuarioLogado->perfil, ['owner', 'admin'])) {
            return response()->json(['message' => 'Somente owner/admin podem criar usuários'], 403);
        }

        $data = $request->validate([
            'nome'     => 'required|string|max:120',
            'email'    => 'required|email|max:150',
            'telefone' => 'nullable|string|max:20',
            'perfil'   => 'required|in:owner,admin,vendedor,tecnico',
            'senha'    => 'required|string|min:6',
        ]);

        if (Usuario::where("email", $data["email"])
            ->where("id_empresa", $usuarioLogado->id_empresa)
            ->exists()) 
        {
            return response()->json(['message' => 'E-mail já cadastrado para esta empresa'], 409);
        }

        $usuario = Usuario::create([
            'id_empresa' => $usuarioLogado->id_empresa,
            'nome'       => $data['nome'],
            'email'      => $data['email'],
            'telefone'   => $data['telefone'] ?? null,
            'perfil'     => $data['perfil'],
            'senha'      => Hash::make($data['senha']),
            'ativo'      => 1,
        ]);

        return response()->json($usuario, 201);
    }
}
