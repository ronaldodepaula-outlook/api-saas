<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Support\Facades\DB;

class SysAuth
{
    public function handle($request, Closure $next)
    {
        $token = $request->header('Authorization');

        if (!$token) {
            return response()->json(['message' => 'Token não informado'], 401);
        }

        // Remove prefixo "Bearer "
        $token = str_replace('Bearer ', '', $token);

        $sessao = DB::table('tb_sys_sessoes')
            ->where('token', $token)
            ->where('data_expiracao', '>', now())
            ->first();

        if (!$sessao) {
            return response()->json(['message' => 'Sessão expirada ou inválida'], 401);
        }

        // Anexa dados do sys admin no request
        $request->merge([
            'sys_user_id' => $sessao->id_sys_usuario
        ]);

        return $next($request);
    }
}
