<p align="center">
  <img src="icones/carinae-planilha-128.png" width="96" alt="Ícone da Carinae Planilha">
</p>

<h1 align="center">Carinae Planilha</h1>

<p align="center">
  <b>A folha de cálculo do CarinaeOS: abre e grava os ficheiros do Excel com os mesmos resultados, os mesmos atalhos e as mesmas abas.</b><br>
  Versão 0.9.31 · <b>BETA</b> · Linux (Wayland e X11) e Windows · Português
</p>

<p align="center">
  <img src="imagens/principal.png" alt="A Carinae Planilha com uma tabela de vendas, formatação condicional e gráficos">
</p>

---

## Porque existe

Quem trabalha com folhas de cálculo no dia a dia usa o **Excel**: os ficheiros chegam do contabilista, dos fornecedores e dos colegas em `.xlsx`. As alternativas livres abrem esses ficheiros, mas mudam os menus, os atalhos, às vezes a formatação, e não correm as macros do Excel.

A **Carinae Planilha** segue outra regra: **tudo tem de funcionar como no Excel**. Os nomes das abas e dos botões, os atalhos (Ctrl+Z, Ctrl+Shift+L, F4…), as fórmulas e o resultado de cada fórmula. Quem sabe usar o Excel sabe usar a Planilha.

É leve (um só programa, sem serviços de fundo), foi feita em Rust para o CarinaeOS e corre também noutros Linux e no **Windows 10 e 11**, com o mesmo aspeto e os mesmos ficheiros.

## Números medidos

Estes números saem de testes automáticos que correm a cada versão, não de estimativas.

| Teste | Resultado |
|---|---|
| Fórmulas de teste (262 livros calculados pelo Excel) com o mesmo resultado que o Excel | **74 313 de 74 338 (99,97 %)** |
| Fórmulas em 26 livros reais do Excel, comparadas com o valor guardado pelo Excel | nos livros de trabalho do dia a dia, **100 %** |
| Funções do Excel que a Planilha conhece | **507**, com os nomes em português |
| Livros de teste que abrem, gravam e reabrem sem perder nada | **266 de 266** |
| Livros reais que abrem, gravam e reabrem sem perder nada | **26 de 26** |
| Livros reais que voltam exatamente ao original depois de inserir/excluir linhas e colunas e desfazer | **26 de 26** |
| Ficheiros gravados que passam no esquema oficial do formato `.xlsx` | **26 de 26** |

As 25 diferenças estão em casos à margem: números aleatórios e a data de hoje (mudam a cada cálculo), um ficheiro que o Excel nunca calculou, uma ligação a outro livro que não existe e a tangente de ângulos enormes, nos últimos algarismos. Até o 29 de fevereiro de 1900 que só o Excel tem existe também aqui, para as datas antigas darem o mesmo.

## Como se compara

Percentagem de proximidade ao Excel no uso do dia a dia (fórmulas, formatar, tabelas, filtros, gráficos, imprimir). A linha da Carinae Planilha junta os números medidos acima com o que falta fazer; as outras são uma avaliação nossa, não uma medição.

| | Dia a dia | Macros do Excel (VBA) | Menus e atalhos do Excel | Trabalho em equipa online |
|---|:---:|:---:|:---:|:---:|
| **Carinae Planilha** | **~85–88 %** | sim, as do dia a dia (com depurador e formulários) | **iguais** | não |
| OnlyOffice | ~85–88 % | não (macros em JavaScript) | parecidos | sim |
| LibreOffice Calc | ~85 % | em parte | diferentes | não |
| WPS Office | ~85 % | em parte | parecidos | sim |
| Google Sheets | ~75 % | não | diferentes | sim |

**Contando tudo o que o Excel tem** (incluindo macros completas, nuvem, IA e Python), a Carinae Planilha está por volta de **73–77 %**.

<p align="center">
  <img src="imagens/comparacao.svg" width="760" alt="Gráfico: proximidade ao Excel no dia a dia">
</p>

## O que já faz

<p align="center">
  <img src="imagens/tabela-filtro.png" alt="Tabela com o filtro aberto numa coluna">
</p>

- **Ficheiros:** abre e grava `.xlsx` e `.xlsm` (com as macros); abre `.xls`, `.ods` e `.csv`. Guarda filtros, seleção, validação, formatação condicional, comentários, gráficos, tabelas e tabelas dinâmicas como o Excel os escreve.
- **Fórmulas:** as funções do Excel em português (SOMA, PROCX, SOMASES, FILTRO, LAMBDA, matrizes dinâmicas…), com o mesmo resultado que o Excel e recálculo só do que mudou.
- **Página Inicial:** formatos de número, estilos de célula, Formatar como Tabela, formatação condicional (barras, escalas de cor, ícones), localizar e substituir.
- **Dados:** classificar, filtro automático e avançado, remover duplicados, texto para colunas, validação, **Obter Dados (Power Query)**, cenários, Atingir Meta, Solver, tabelas dinâmicas.
- **Gráficos:** colunas, barras, linhas, área, pizza, rosca, dispersão, bolhas, radar, cascata, funil, histograma, caixa e bigodes, mapa de árvore, explosão solar, pizza de pizza, ações, minigráficos.
- **Previsão:** Planilha de Previsão e as funções PREVISÃO.ETS, com o gráfico e os limites de confiança.
- **Segmentações de dados** em tabelas dinâmicas e em tabelas normais, gravadas para o Excel as mostrar.
- **Macros (VBA):** corre as macros do Excel e grava macros; depurador (F8, pontos de interrupção, Janela Imediata), formulários (UserForms) que o Excel abre, eventos (Workbook_Open, Worksheet_Change) e Pasta de Macros Pessoal.
- **Automatizar com Python:** Editor Python com scripts que leem e escrevem no livro aberto, um botão na folha (com forma e cores à escolha) que inicia e para o script e mostra se está a correr, e agendamento. Scripts feitos no Windows para o Excel (`win32com`) correm sem mudanças.
- **Idiomas:** menus em português ou inglês; fórmulas também em inglês, espanhol, francês, alemão ou italiano. **Pesquisar (Alt+Q)** encontra qualquer comando.
- **Imprimir e PDF**, revisão (proteger folha e livro), Salvamento Automático e recuperação de ficheiros.

<p align="center">
  <img src="imagens/formulas.png" alt="Aba Fórmulas com SOMASES e um gráfico de pizza">
</p>

<p align="center">
  <img src="imagens/graficos.png" alt="Menu de gráficos da aba Inserir">
</p>

<p align="center">
  <img src="imagens/python.png" alt="Editor Python a ler a folha aberta, com a Saída do script">
</p>

## O que ainda falta

- Gráficos de superfície e 3D a sério.
- Funções que dependem de serviços online da Microsoft (IMAGEM, HISTÓRICODEAÇÕES, TRADUZIR, COPILOT, Python no Excel).
- No Windows: a verificação ortográfica (falta trazer os dicionários) e a assinatura digital do programa.
- Trabalho em equipa online.

A Planilha é **BETA**: use-a, mas guarde cópias dos ficheiros importantes.

## Instalar

**No CarinaeOS:** abra a loja **Órbita** e instale a Carinae Planilha. As atualizações chegam sozinhas: a Planilha avisa quando há versão nova.

**Noutro Debian ou Ubuntu (64 bits):**

```bash
curl -fsSL https://leothemurphy.github.io/carinae-planilha/ligar.sh | sudo bash
sudo apt install carinae-planilha
```

O primeiro comando liga este repositório (assinado) ao `apt`; o segundo instala a Planilha.

**No Windows 10 ou 11 (64 bits):** descarregue [CarinaePlanilha-windows.zip](https://leothemurphy.github.io/carinae-planilha/windows/CarinaePlanilha-windows.zip), extraia-o e abra `carinae-planilha.exe`. Não precisa de instalar nada. Na primeira vez, o Windows pode mostrar «O Windows protegeu o computador»: carregue em «Mais informações» › «Executar mesmo assim». A Planilha também avisa quando há versão nova; «Atualizar agora» descarrega o `.zip`, que se extrai por cima da pasta. Para os scripts Python, instale o Python de [python.org](https://www.python.org).

## Licença

© CarinaeOS / Leonardo Mendes. Todos os direitos reservados. A Carinae Planilha pode ser instalada e usada gratuitamente; o código não é público.

Usa bibliotecas de terceiros, cada uma com a sua licença: o motor de cálculo é uma versão alterada do [IronCalc](https://github.com/ironcalc/IronCalc) (MIT ou Apache-2.0) e as janelas são feitas com [Slint](https://slint.dev) (licença Royalty-free 2.0). A lista completa e os textos das licenças vêm com o programa: no Linux em `/usr/share/doc/carinae-planilha/AVISOS-DE-TERCEIROS.gz`, no Windows em `AVISOS-DE-TERCEIROS.txt`, na pasta do programa.

<p align="center"><a href="https://slint.dev"><img src="https://raw.githubusercontent.com/slint-ui/slint/master/logo/MadeWithSlint-logo-light.svg" height="48" alt="Made with Slint"></a></p>

Excel é uma marca da Microsoft; a Carinae Planilha não tem ligação à Microsoft.

<p align="center"><a href="https://carinae-os.pt">carinae-os.pt</a></p>
