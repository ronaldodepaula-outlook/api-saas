<?php

namespace App\Http\Middleware;

use Closure;
use App\Models\Usuario;

class EmpresaRole
{
    public function handle($request, Closure $next, ...$roles)
    {
        $usuarioId = $request->auth_usuario_id;
        
        if (!$usuarioId) {
            return response()->json(['message' => 'Usuário não autenticado'], 401);
        }

        $usuario = Usuario::find($usuarioId);

        if (!$usuario) {
            return response()->json(['message' => 'Usuário não encontrado'], 404);
        }

        // Verificar se o usuário está ativo
        if (!$usuario->ativo || $usuario->ativo == 0) {
            return response()->json([
                'message' => 'Usuário inativo ou desabilitado',
                'usuario_id' => $usuarioId,
                'ativo' => $usuario->ativo
            ], 403);
        }

        // Se roles foram especificadas, validar o perfil do usuário
        if (!empty($roles) && !in_array($usuario->perfil, $roles)) {
            return response()->json([
                'message' => 'Permissão negada para este recurso',
                'perfil_usuario' => $usuario->perfil,
                'perfis_necessarios' => $roles
            ], 403);
        }

        return $next($request);
    }
}
