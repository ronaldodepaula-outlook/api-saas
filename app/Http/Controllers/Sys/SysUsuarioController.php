<?php

namespace App\Http\Controllers\Sys;

use App\Http\Controllers\Controller;
use App\Models\SysUsuario;
use Illuminate\Http\Request;

class SysUsuarioController extends Controller
{
    public function index()
    {
        $usuarios = SysUsuario::select('id_sys_usuario', 'nome', 'email', 'perfil', 'ativo', 'created_at')
                              ->orderBy('nome')
                              ->get();

        return response()->json($usuarios);
    }
    
    public function alterarStatus(Request $request, $id)
    {
        $data = $request->validate([
            'ativo' => 'required|boolean'
        ]);

        $usuario = SysUsuario::findOrFail($id);

        $usuario->ativo = $data['ativo'];
        $usuario->save();

        return response()->json([
            'message' => $data['ativo'] 
                ? 'Administrador desbloqueado com sucesso' 
                : 'Administrador bloqueado com sucesso',
            'usuario' => $usuario
        ]);
    }


}
