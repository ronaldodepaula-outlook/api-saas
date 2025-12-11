<?php

namespace App\Http\Controllers;

use App\Models\SysUsuario;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    // POST /api/sys/login  (login do administrador SaaS)
    public function loginSys(Request $request)
    {
        $data = $request->validate([
            'email'    => 'required|email',
            'senha'    => 'required|string',
            'device'   => 'nullable|string',
            'ip'       => 'nullable|ip',
        ]);

        $user = SysUsuario::where('email', $data['email'])
            ->where('ativo', 1)
            ->first();

        if (!$user || !Hash::check($data['senha'], $user->senha)) {
            return response()->json(['message' => 'Credenciais inválidas'], 401);
        }

        $token = Str::uuid()->toString();

        // Aqui usamos TABELA DE SESSÃO do sys, se você quiser separar da TB_SESSOES.
        DB::table('tb_sys_sessoes')->insert([
            'id_sys_usuario' => $user->id_sys_usuario,
            'token'          => $token,
            'ip'             => $data['ip'] ?? request()->ip(),
            'device'         => $data['device'] ?? 'desconhecido',
            'data_expiracao' => now()->addHours(8),
            'created_at'     => now(),
        ]);

        return response()->json([
            'token' => $token,
            'usuario' => [
                'id'     => $user->id_sys_usuario,
                'nome'   => $user->nome,
                'email'  => $user->email,
                'perfil' => $user->perfil,
            ]
        ]);

    }

    public function registerSysAdmin(Request $request)
    {
        try {
            $data = $request->validate([
                'nome'  => 'required|string|max:200',
                'email' => 'required|email|max:150|unique:tb_sys_usuarios,email',
                'senha' => 'required|string|min:6',
                'perfil' => 'required|in:super_admin,admin,financeiro,suporte'
            ]);
        } catch (ValidationException $e) {
            return response()->json(['errors' => $e->errors()], 422);
        }

        // Criar usuário no banco
        try {
            $user = SysUsuario::create([
                'nome'   => $data['nome'],
                'email'  => $data['email'],
                'senha'  => Hash::make($data['senha']),
                'perfil' => $data['perfil'],
                'ativo'  => 1
            ]);
        } catch (\Exception $e) {
            Log::error('Erro ao criar SysUsuario: ' . $e->getMessage());
            return response()->json(['message' => 'Erro ao criar usuário.'], 500);
        }

        return response()->json([
            'message' => 'Usuário administrador criado com sucesso.',
            'usuario' => [
                'id'     => $user->id_sys_usuario,
                'nome'   => $user->nome,
                'email'  => $user->email,
                'perfil' => $user->perfil
            ]
        ], 201);
    }

    public function alterarSenhaSys(Request $request)
    {
        $data = $request->validate([
            'senha_atual' => 'required|string|min:6',
            'nova_senha'  => 'required|string|min:6|confirmed'
        ]);

        $usuario = SysUsuario::find($request->sys_user_id);

        if (!$usuario || !Hash::check($data['senha_atual'], $usuario->senha)) {
            return response()->json(['message' => 'Senha atual incorreta'], 401);
        }

        $usuario->senha = Hash::make($data['nova_senha']);
        $usuario->save();

        return response()->json(['message' => 'Senha alterada com sucesso']);
    }

    
}
