<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Support\Facades\DB;

class EmpresaAuth
{
    public function handle($request, Closure $next)
    {
        $token = $request->header('Authorization');

        if (!$token) {
            return response()->json(['message' => 'Token não informado'], 401);
        }

        $token = str_replace('Bearer ', '', $token);

        $sessao = DB::table('tb_sessoes')
            ->where('token', $token)
            ->where('data_expiracao', '>', now())
            ->first();

        if (!$sessao) {
            return response()->json(['message' => 'Sessão inválida ou expirada'], 401);
        }

        // Anexa id_usuario e id_empresa no request
        $request->merge([
            'auth_usuario_id' => $sessao->id_usuario,
            'auth_empresa_id' => $sessao->id_empresa,
        ]);

        return $next($request);
    }
}
