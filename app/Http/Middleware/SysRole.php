<?php

namespace App\Http\Middleware;

use Closure;

class SysRole
{
    public function handle($request, Closure $next, ...$roles)
    {
        $usuario = \App\Models\SysUsuario::find($request->sys_user_id);

        if (!$usuario || !$usuario->ativo) {
            return response()->json(['message' => 'Usuário não autorizado'], 403);
        }

        if (!in_array($usuario->perfil, $roles)) {
            return response()->json(['message' => 'Permissão negada'], 403);
        }

        return $next($request);
    }
}
