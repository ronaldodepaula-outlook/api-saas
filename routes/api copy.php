<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\Sys\SysDashboardController;
use App\Http\Controllers\Sys\SysFinanceiroController;
use App\Http\Controllers\Sys\SysEmpresaController;
use App\Http\Controllers\Sys\SysUsuarioController;
use App\Http\Controllers\AuthEmpresaController;
/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});


// ========================
// ROTAS ADMIN DO SAAS
// ========================

// Login do admin da plataforma
Route::post('/sys/login', [AuthController::class, 'loginSys']);
Route::post('/sys/register', [AuthController::class, 'registerSysAdmin']);


// Rotas protegidas (ex.: middleware sys.auth)
Route::middleware(['sys.auth'])->prefix('sys')->group(function () {

    // Alterar senha do usuário logado
    Route::put('/alterar-senha', [AuthController::class, 'alterarSenhaSys']);

    // Usuários SYS
    Route::get('/usuarios', [SysUsuarioController::class, 'index']);
    Route::patch('/usuarios/{id}/status', [SysUsuarioController::class, 'alterarStatus']);

    // Dashboard geral
    Route::get('/dashboard', [SysDashboardController::class, 'index']);

    // Empresas
    Route::get('/empresas', [SysEmpresaController::class, 'index']);
    Route::get('/empresas/{id}', [SysEmpresaController::class, 'show']);
    Route::post('/empresas', [SysEmpresaController::class, 'store']);
    Route::put('/empresas/{id}', [SysEmpresaController::class, 'update']);
    Route::patch('/empresas/{id}/status', [SysEmpresaController::class, 'alterarStatus']);
    Route::get('/empresas/{id}/assinaturas', [SysEmpresaController::class, 'listarAssinaturas']);
    Route::get('/empresas/{id}/cobrancas', [SysEmpresaController::class, 'listarCobrancas']);

    // Financeiro SaaS
    Route::get('/financeiro/receita-mensal', [SysFinanceiroController::class, 'receitaMensal']);
    Route::get('/financeiro/mrr', [SysFinanceiroController::class, 'mrr']);
    Route::get('/financeiro/churn', [SysFinanceiroController::class, 'churn']);
    Route::get('/financeiro/faturamento', [SysFinanceiroController::class, 'faturamentoPorPeriodo']);
});

Route::prefix('auth')->group(function () {
    Route::post('/login', [AuthEmpresaController::class, 'login']);
    Route::post('/logout', [AuthEmpresaController::class, 'logout'])->middleware('empresa.auth');
    Route::get('/me', [AuthEmpresaController::class, 'me'])->middleware('empresa.auth');
    Route::post('/alterar-senha', [AuthEmpresaController::class, 'alterarSenha'])->middleware('empresa.auth');
    Route::post('/usuarios', [AuthEmpresaController::class, 'criarUsuario'])->middleware(['empresa.auth','empresa.role:owner,admin']);
});