# User Flows — Sistema de Gerenciamento de Baterias

## 1) Recuperação de Senha

1. Usuário acessa a tela "Esqueci a senha" no frontend
2. Envia e-mail e tipo (EMPRESA/SYS) para `POST /api/auth/recuperar-senha/solicitar`
3. API gera `token` e envia e-mail com `resetUrl` (ex.: `https://frontend/recuperar-senha?token=...&tipo=EMPRESA`)
4. Usuário clica no link → frontend exibe formulário para nova senha
5. Frontend envia `POST /api/auth/recuperar-senha/resetar` com token e nova senha
6. API valida token e atualiza senha

## 2) Onboarding de Empresa (cadastro)

1. Cliente acessa formulário de cadastro no frontend
2. Frontend chama `POST /api/auth/register-empresa` com dados da empresa e usuário
3. API cria `tb_empresas` + conta inicial e retorna credenciais (ou solicita verificação por e-mail)
4. Usuário faz login em `POST /api/auth/login`
5. Após login, usuário é redirecionado ao dashboard

## 3) Fluxo de Venda / Atendimento (resumido)

1. Criar cliente (`POST /api/clientes`) ou selecionar cliente existente
2. Criar atendimento (`POST /api/atendimentos`) com itens (baterias, serviços)
3. Escolher finalizadora (método de pagamento) e finalizar venda
4. Sistema gera entrada em `tb_conta_recebers` (se parcelado) e registra fluxo de caixa

## 4) Gestão de Estoque

1. Produto cadastrado (`POST /api/baterias`)
2. Movimentar estoque (`POST /api/estoque/movimentar`) — entrada/saída
3. Consultar histórico (`GET /api/estoque/{id_bateria}/movimentacoes`)

---

Cada fluxo deve ser mapeado no frontend com telas e estados (loading, success, error).
Sugestão: crie diagramas de fluxo em `docs/assets` (PNG/GIF) para incluir nos documentos.