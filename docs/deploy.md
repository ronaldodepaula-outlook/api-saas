# Deploy & Versões Online

Guia rápido para publicar o frontend, API e mobile.

## Frontend (Vercel / Netlify)

- Configure `FRONTEND_URL` para a URL gerada.
- Build: configure variável `BUILD_COMMAND` (ex.: `npm run build`) e `OUTPUT_DIR`.

## API (Render / Railway / Heroku)

- Recomendado: Render ou Railway para APIs PHP/Laravel simples.
- Passos gerais:
  1. Criar service (Render: Web Service). Escolher ramo do Git.
  2. Definir `start` command: `php artisan serve --host=0.0.0.0 --port=$PORT` (Render gerencia porta)
  3. Variáveis de ambiente:
     - `APP_KEY`, `APP_ENV=production`, `APP_DEBUG=false`, `DB_*`, `MAIL_*`, `FRONTEND_URL`
  4. Rodar migrations após deploy: `php artisan migrate --force`

### Banco de dados

- Use provedor de DB (RDS, ClearDB, Railway Postgres/MySQL, Render managed DB)
- Definir backups automáticos

### SSL e Domínio

- Configurar CNAME/A para o domínio
- Usar SSL gerenciado pela plataforma

## Mobile (Expo Publish)

- Para apps que usam Expo, rode `expo publish` e compartilhe link público.

## Dicas CI/CD

- Criar workflow que roda `composer install --no-dev`, `phpunit` e `php artisan migrate --force` (somente em production com cuidado)
- Sempre definir `APP_DEBUG=false` em produção para evitar vazamentos.

---

Lista de plataformas sugeridas:
- Frontend: Vercel, Netlify
- API: Render, Railway
- Mobile: Expo Publish

Se quiser, eu posso preparar um `deploy checklist` específico com comandos e exemplos para Render ou Railway.