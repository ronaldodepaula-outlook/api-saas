# Google Docs — Importando e Publicando Documentação

Este documento explica como transformar os arquivos Markdown em Google Docs (GDoc) e gerar uma versão oficial online.

## Opções para criar um GDoc a partir do Markdown

1. Copiar e colar (simples)
   - Abra `docs/*.md` no editor (VSCode)
   - Copie o conteúdo e cole em um novo Google Doc — revise formatação

2. Converter via Pandoc (mantém formatação melhor)

```bash
# Instalar pandoc
sudo apt install pandoc
# Converter
pandoc docs/PROJECT_README.md -o project-readme.docx
# Após gerar .docx, abra no Google Drive (Upload) e abra com Google Docs para converter.
```

3. Usar integração com GitHub + Google Drive (terceiros)

## Fluxo operacional (GDoc)

- Crie um Google Doc por cada artefato importante: `API`, `Operacional`, `DB Schema`, `User Flows`.
- Coloque imagens e GIFs exportados em `docs/assets` e faça upload no GDoc (Insert > Image).

## Compartilhamento e validação

- Defina permissões de visualização/edição
- Use comentários para validação com stakeholders

Se quiser, eu posso gerar um `.docx` a partir do Markdown (usando `pandoc` localmente) e deixá-lo pronto para upload.