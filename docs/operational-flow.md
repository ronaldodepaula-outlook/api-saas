# Operational Flow / Runbook

## Objetivo

Documentar operações rotineiras, monitoramento e procedimentos de recuperação.

## Start / Deploy

1. Atualizar código e rodar migrations
```
composer install
php artisan migrate --force
php artisan config:cache
php artisan route:cache
```

2. Reiniciar workers (se aplicável)
```
php artisan queue:restart
```

## Backup do banco

- Recomenda-se backups diários do MySQL e retenção de pelo menos 14 dias.
- Exemplo (mysqldump):
```
mysqldump -u user -p database > backup-$(date +%F).sql
```

## Logs e monitoramento

- Logs: `storage/logs/laravel.log`
- Monitoramento: configurar alertas para erros 5xx e filas com falhas

## Rotina de manutenção

- Limpar cache: `php artisan cache:clear`
- Limpar config: `php artisan config:clear`
- Rotinas de limpeza de tokens e dados sensíveis via CRON

## Procedimento de incidente (exemplo de e-mail não entregue)

1. Verificar logs Laravel
2. Verificar transcript SMTP (se SMTPDebug estiver habilitado localmente)
3. Checar SPF/DKIM para domínio `rdpsolutions.online`
4. Abrir chamado com provedor de hospedagem (HostGator) se necessário

## Contatos operacionais

- Suporte técnico: `suporte@rdpsolutions.online`

---

Mantenha este documento atualizado com times responsáveis, runbooks de recovery e SLAs.