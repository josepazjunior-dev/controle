# Como gerar o EXE online usando GitHub Actions

Este projeto já vem com o arquivo:

`.github/workflows/build-windows-exe.yml`

Ele permite gerar o executável Windows online usando um runner Windows do GitHub Actions.

## Passo a passo

1. Crie uma conta no GitHub, se ainda não tiver.
2. Crie um repositório novo.
3. Envie para o repositório todos os arquivos de dentro desta pasta do projeto.
   - Importante: não envie apenas o ZIP fechado.
   - O arquivo `main.py` precisa ficar na raiz do repositório.
   - A pasta `.github/workflows/` precisa ir junto.
4. Depois de enviar, abra a aba **Actions** do repositório.
5. Clique no fluxo **Gerar EXE Windows**.
6. Clique em **Run workflow**.
7. Aguarde finalizar.
8. No final da execução, baixe o artifact chamado:

`Controle-Financeiro-2026-Windows`

Dentro dele estará o arquivo:

`Controle Financeiro 2026.exe`

## Observações importantes

- O EXE deve ser gerado em ambiente Windows.
- Por isso o workflow usa `runs-on: windows-latest`.
- O banco de dados do cliente fica em `%LOCALAPPDATA%\ControleFinanceiro2026\financeiro_2026.db`, então atualizar o programa não apaga os dados do cliente.
- Na primeira abertura, alguns antivírus podem alertar sobre executáveis gerados por PyInstaller. Para vender profissionalmente, o ideal é assinar digitalmente o executável no futuro.
