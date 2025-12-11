<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

// ===============================
// IMPORTAÇÃO DOS CONTROLLERS
// ===============================

// --- SYS (Admin da Plataforma) ---
use App\Http\Controllers\AuthController;
use App\Http\Controllers\Sys\SysEmpresaController;
use App\Http\Controllers\Sys\SysFinanceiroController;
use App\Http\Controllers\Sys\SysDashboardController;
use App\Http\Controllers\Sys\SysUsuarioController;

// --- AUTH EMPRESA ---
use App\Http\Controllers\AuthEmpresaController;

// --- Módulos Empresa (Operação) ---
use App\Http\Controllers\BateriaController;
use App\Http\Controllers\EstoqueController;
use App\Http\Controllers\AtendimentoController;
use App\Http\Controllers\ClienteController;
use App\Http\Controllers\VeiculoController;
use App\Http\Controllers\FinalizadoraController;
use App\Http\Controllers\CategoriaController;
use App\Http\Controllers\GrupoController;
use App\Http\Controllers\SubgrupoController;

// --- Financeiro Empresa ---
use App\Http\Controllers\FinanceiroController;
use App\Http\Controllers\FluxoCaixaController;

// --- BI / ANALYTICS Empresa ---
use App\Http\Controllers\BI\BIDashboardEmpresaController;
use App\Http\Controllers\BI\BIEstoqueEmpresaController;
use App\Http\Controllers\BI\BIFinanceiroEmpresaController;

use App\Http\Controllers\PasswordRecoveryController;


Route::prefix('auth/recuperar-senha')->group(function () {
    Route::post('/solicitar', [PasswordRecoveryController::class, 'solicitar']);
    Route::post('/validar-token', [PasswordRecoveryController::class, 'validarToken']);
    Route::post('/resetar', [PasswordRecoveryController::class, 'resetarSenha']);
});

// Endpoint de teste para validar configuração de mail
Route::get('/auth/test-mail', [PasswordRecoveryController::class, 'testMail']);

// 🔓 ROTAS PÚBLICAS (SEM AUTENTICAÇÃO)
// ===============================================

// --- SYS ADMIN (SUPER ADMIN) ---
Route::post('/sys/register', [AuthController::class, 'registerSysAdmin']);  
// Criação do primeiro administrador geral da plataforma

Route::post('/sys/login', [AuthController::class, 'loginSys']);  
// Login do administrador SaaS


// --- EMPRESA (USUÁRIO DO CLIENTE) ---
Route::prefix('auth')->group(function () {
    Route::post('/login', [AuthEmpresaController::class, 'login']);  
    // Login do usuário da empresa
});

Route::post('/auth/register-empresa', [AuthEmpresaController::class, 'registerEmpresa']);


// ===============================================
// 🔐 ROTAS PROTEGIDAS — ADMINISTRAÇÃO DO SISTEMA (SYS)
// Middleware: sys.auth → valida token do admin SaaS
// Middleware: sys.role → valida permissões (super_admin, admin, financeiro, suporte)
// ===============================================

Route::middleware(['sys.auth'])->prefix('sys')->group(function () {

    // -------------------------------------------
    // 🔧 SYS — ESTÁTICO / PERFIL DO ADMIN
    // -------------------------------------------
    Route::post('/alterar-senha', [AuthController::class, 'alterarSenhaSys']);

    // -------------------------------------------
    // 👥 SYS — GERENCIAMENTO DE USUÁRIOS ADMINISTRATIVOS
    // Somente SUPER_ADMIN pode mexer
    // -------------------------------------------
    Route::middleware(['sys.role:super_admin'])->group(function () {
        Route::get('/usuarios', [SysUsuarioController::class, 'index']);
        Route::patch('/usuarios/{id}/status', [SysUsuarioController::class, 'alterarStatus']);
    });

    // -------------------------------------------
    // 🧩 SYS — DASHBOARD GERAL DO SAAS
    // Perfis permitidos: super_admin, admin, suporte, financeiro
    // -------------------------------------------
    Route::get('/dashboard', [SysDashboardController::class, 'index'])
        ->middleware('sys.role:super_admin,admin,suporte,financeiro');

    // -------------------------------------------
    // 🏢 SYS — GESTÃO DE EMPRESAS (CLIENTES DO SAAS)
    // -------------------------------------------
    Route::middleware(['sys.role:super_admin,admin'])->group(function () {
        Route::get('/empresas', [SysEmpresaController::class, 'index']);
        Route::get('/empresas/{id}', [SysEmpresaController::class, 'show']);
        Route::post('/empresas', [SysEmpresaController::class, 'store']);
        Route::put('/empresas/{id}', [SysEmpresaController::class, 'update']);
        Route::patch('/empresas/{id}/status', [SysEmpresaController::class, 'alterarStatus']);

        // Listas
        Route::get('/empresas/{id}/assinaturas', [SysEmpresaController::class, 'listarAssinaturas']);
        Route::get('/empresas/{id}/cobrancas', [SysEmpresaController::class, 'listarCobrancas']);
    });

    // -------------------------------------------
    // 💰 SYS — FINANCEIRO GLOBAL DO SISTEMA SAAS
    // Perfis: super_admin, financeiro
    // -------------------------------------------
    Route::prefix('financeiro')->middleware('sys.role:super_admin,financeiro')->group(function () {
        Route::get('/receita-mensal', [SysFinanceiroController::class, 'receitaMensal']);
        Route::get('/mrr', [SysFinanceiroController::class, 'mrr']);
        Route::get('/churn', [SysFinanceiroController::class, 'churn']);
        Route::get('/faturamento', [SysFinanceiroController::class, 'faturamentoPorPeriodo']);
    });
});


// ==========================================================
// 🔐 ROTAS PROTEGIDAS — MÓDULOS DAS EMPRESAS (CLIENTES SAAS)
// Middleware: empresa.auth → valida token do usuário da empresa
// Middleware: empresa.role → valida perfil (owner, admin, vendedor, tecnico)
// ==========================================================

Route::middleware(['empresa.auth'])->group(function () {

    // -------------------------------------------
    // 👤 AUTENTICAÇÃO EMPRESA
    // -------------------------------------------
    Route::post('/auth/logout', [AuthEmpresaController::class, 'logout']);
    Route::get('/auth/me', [AuthEmpresaController::class, 'me']);
    Route::post('/auth/alterar-senha', [AuthEmpresaController::class, 'alterarSenha']);

    // Criar usuários internos (somente owner/admin)
    Route::post('/auth/usuarios', [AuthEmpresaController::class, 'criarUsuario'])
        ->middleware('empresa.role:owner,admin');

    // DEBUG: retorna ids da sessão e finalizadoras da empresa autenticada
    Route::get('/debug/auth-info', function (\Illuminate\Http\Request $request) {
        $idEmpresa = $request->auth_empresa_id ?? null;
        $idUsuario = $request->auth_usuario_id ?? null;

        $finalizadoras = [];
        if ($idEmpresa) {
            $finalizadoras = \App\Models\Finalizadora::where('id_empresa', $idEmpresa)->get();
        }

        return response()->json([
            'auth_empresa_id' => $idEmpresa,
            'auth_usuario_id' => $idUsuario,
            'finalizadoras_count' => is_array($finalizadoras) ? count($finalizadoras) : $finalizadoras->count(),
            'finalizadoras' => $finalizadoras,
        ]);
    });


    // ====================================================
    // 📦 ESTOQUE / PRODUTOS / OPERAÇÃO
    // ====================================================

    // --- BATERIAS ---
    Route::apiResource('baterias', BateriaController::class);

    // --- ESTOQUE ---
    Route::get('/estoque', [EstoqueController::class, 'index']);
    Route::post('/estoque/movimentar', [EstoqueController::class, 'movimentar']);
    Route::get('/estoque/{id_bateria}/movimentacoes', [EstoqueController::class, 'listarMovimentacoes']);


    // ====================================================
    // 🛠 ATENDIMENTO / VENDAS
    // ====================================================

    Route::apiResource('atendimentos', AtendimentoController::class)
        ->only(['index', 'store', 'show']);


    // ====================================================
    // 👥 CLIENTES E VEÍCULOS
    // ====================================================

    Route::apiResource('clientes', ClienteController::class);
    // Dashboard detalhado do cliente (CRM): compras, veículos, garantias, notificações
    Route::get('/clientes/{id}/dashboard', [ClienteController::class, 'dashboard']);
    Route::apiResource('veiculos', VeiculoController::class);
    // Lista veículos por cliente
    Route::get('/clientes/{id}/veiculos', [VeiculoController::class, 'listarPorCliente']);

    Route::apiResource('categorias', CategoriaController::class);
    Route::apiResource('grupos', GrupoController::class);
    Route::apiResource('subgrupos', SubgrupoController::class);
    Route::apiResource('finalizadoras', FinalizadoraController::class);

    // Relações: categorias -> grupos / subgrupos, grupos -> subgrupos, subgrupos -> grupo/categoria
    Route::get('/categorias/{id}/grupos', [CategoriaController::class, 'listarGrupos']);
    Route::get('/categorias/{id}/subgrupos', [CategoriaController::class, 'listarSubgrupos']);
    Route::get('/grupos/{id}/subgrupos', [GrupoController::class, 'listarSubgrupos']);
    Route::get('/subgrupos/{id}/grupo', [SubgrupoController::class, 'grupo']);
    Route::get('/subgrupos/{id}/categoria', [SubgrupoController::class, 'categoria']);


    // ====================================================
    // 💰 FINANCEIRO (EMPRESA)
    // ====================================================

    Route::prefix('financeiro')->group(function () {

        // CONTAS A RECEBER
        Route::get('/contas/receber', [FinanceiroController::class, 'listarReceber']);
        Route::post('/contas/receber/{id}/receber', [FinanceiroController::class, 'receber']);

        // CONTAS A PAGAR
        Route::get('/contas/pagar', [FinanceiroController::class, 'listarPagar']);
        Route::post('/contas/pagar/{id}/pagar', [FinanceiroController::class, 'pagar']);

        // FLUXO DE CAIXA
        Route::get('/fluxo', [FluxoCaixaController::class, 'index']);
    });


    // ====================================================
    // 📊 BI / ANALYTICS (EMPRESA)
    // ====================================================

    Route::prefix('bi')->group(function () {

        // Dashboard principal
        Route::get('/dashboard', [BIDashboardEmpresaController::class, 'index']);

        // Estoque analítico
        Route::get('/estoque', [BIEstoqueEmpresaController::class, 'estoqueAnalitico']);

        // Financeiro
        Route::get('/financeiro/vendas-mensal', [BIFinanceiroEmpresaController::class, 'vendasMensal']);
        Route::get('/financeiro/despesas-mensal', [BIFinanceiroEmpresaController::class, 'despesasMensal']);
        Route::get('/financeiro/lucro-mensal', [BIFinanceiroEmpresaController::class, 'lucroMensal']);

        // Produtos mais vendidos
        Route::get('/vendas/top-produtos', [BIFinanceiroEmpresaController::class, 'produtosMaisVendidos']);
    });
});
