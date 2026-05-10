# Controle Financeiro Pessoal 2026 — Versão 1.0

Sistema offline de controle financeiro pessoal para Windows, focado no público brasileiro.

## O que esta versão 1.0 entrega

- Interface moderna com **CustomTkinter**.
- Banco de dados local **SQLite**.
- Funcionamento **offline**.
- Dashboard com cards e gráficos.
- Cadastro, edição, exclusão e consulta de entradas e saídas.
- Categorias brasileiras pré-cadastradas.
- Cadastro e manutenção de categorias pelo usuário.
- Despesas parceladas com geração automática de parcelas mensais.
- Contas a pagar, contas vencidas e dívidas futuras.
- Calendário financeiro simples por mês/ano dentro da tela de lançamentos e relatórios.
- Relatórios simples com exportação para CSV e PDF.
- Backup completo.
- Backup apenas de contas futuras/prestações a vencer.
- Restauração com backup automático de segurança antes de qualquer alteração.
- Preparado para atualizações sem apagar o banco do usuário.

## Estrutura do projeto

```text
controle_financeiro_2026/
├── app/
│   ├── app_ui.py          # Interface CustomTkinter
│   ├── backup.py          # Backup e restauração
│   ├── config.py          # Caminhos e versão
│   ├── database.py        # SQLite, CRUD, consultas e parcelamento
│   ├── utils.py           # Datas, moeda, utilitários
│   └── __init__.py
├── main.py                # Entrada do sistema
├── requirements.txt       # Dependências
├── rodar_sistema.bat      # Roda em modo desenvolvimento no Windows
├── gerar_exe_windows.bat  # Gera o .exe com PyInstaller
└── ControleFinanceiro2026.iss # Script Inno Setup opcional
```

## Como testar no Windows

1. Instale o Python 3.11 ou 3.12 para Windows.
2. Extraia o `.zip` do projeto.
3. Clique duas vezes em:

```text
rodar_sistema.bat
```

Esse arquivo cria o ambiente virtual, instala as dependências e abre o sistema.

## Como gerar o executável .exe

No Windows, clique duas vezes em:

```text
gerar_exe_windows.bat
```

Ao finalizar, o executável ficará em:

```text
dist\Controle Financeiro 2026\Controle Financeiro 2026.exe
```

## Onde ficam os dados do cliente

O banco de dados não fica dentro da pasta do programa. Ele fica em:

```text
%LOCALAPPDATA%\ControleFinanceiro2026\financeiro_2026.db
```

Isso é importante porque, quando você instalar uma versão nova do sistema, os dados antigos do cliente não serão apagados automaticamente.

## Onde ficam os backups

```text
%LOCALAPPDATA%\ControleFinanceiro2026\backups
```

Nomes automáticos:

```text
backup-financeiro-2026-completo-DD-MM-AAAA-HHMMSS.zip
backup-financeiro-2026-contas-futuras-DD-MM-AAAA-HHMMSS.zip
```

## Como criar instalador com Inno Setup

1. Primeiro gere o executável com `gerar_exe_windows.bat`.
2. Instale o Inno Setup.
3. Abra o arquivo:

```text
ControleFinanceiro2026.iss
```

4. Clique em **Compile**.
5. O instalador será criado na pasta:

```text
instalador\Instalador-Controle-Financeiro-2026.exe
```

## Observações importantes

- Esta versão não usa login, internet, nuvem ou assinatura.
- O sistema é local e offline.
- A exportação PDF usa o Matplotlib, sem dependência extra como ReportLab.
- O backup completo guarda categorias, lançamentos, parcelas, contas pagas, pendentes, vencidas e configurações.
- O backup de contas futuras guarda contas pendentes, vencidas não pagas, parcelas futuras e dívidas com vencimento futuro, inclusive de 2027 em diante.

## Próximas melhorias sugeridas para a versão 1.1

- Filtro avançado por descrição, categoria, valor e forma de pagamento.
- Tela de calendário visual mensal.
- Melhor editor de parcelas em lote.
- Importação de CSV bancário.
- Tema visual com identidade da sua marca.
- Ícone profissional do executável.
