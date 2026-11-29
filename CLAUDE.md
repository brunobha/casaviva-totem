# CLAUDE.md

Guia de arquitetura do `casaviva-totem`. Leia antes de mexer em qualquer coisa.

## O que é este projeto

App Flutter "casca" que roda nos totens **Clover Kiosk** da igreja Casa Viva (Android 10, tela 24" vertical + tela 8", impressora e maquininha embutidas). Ele abre em tela cheia uma **interface web servida pelo servidor** (a cafeteria em `/totem/{chave}` do casaviva-cafeteria e o totem de dízimos e ofertas em `/totem/{chave}` do casaviva, API `api/totem-dizimo/*`; os dois servidores implementam o mesmo contrato abaixo) e oferece a essa página três recursos nativos: **pagar** (SiTef Sales App por intent), **imprimir** (impressora Clover) e **estado do aparelho**.

**Toda regra de negócio fica no servidor.** A casca não tem tela de negócio: só Configuração inicial, a tela do Totem (WebView) e Manutenção. Se algo parece precisar de regra nova aqui, o lugar certo é a página web.

Mesma stack e regras do app de membros (`../casaviva-app`): Flutter, Riverpod 3 (`@riverpod`/riverpod_generator), freezed, MVVM, tema da marca copiado (`core/theme`), pt-BR, dartdoc em toda classe pública, nunca o caractere travessão em código Dart.

## Arquitetura

```
lib/
  main.dart               retrato, imersivo, erro fatal -> travar (exigência Clover)
  app.dart                MaterialApp; Configuração (sem config) ou Totem
  core/
    nativo/               TotemNativo: interface + MethodChannel `casaviva/totem`
    storage/              ArmazenamentoLocal (flutter_secure_storage)
    theme/                AppColors, AppTextStyles, AppDimens, AppTheme (copiados do app), AppIcons
    widgets/              AppButton, AppLogo, AppShimmer (copiados do app)
    providers.dart        montagem das dependências (Provider manual, como no app)
  data/
    models/               TotemConfig, ResultadoPagamento/PedidoPagamento, EstadoAparelho (freezed)
    repositories/         ConfiguracaoRepository, PagamentosPendentesRepository
    services/             ServicoPagamento (SiTef ou simulado), ServicoImpressao (Clover ou log)
  features/
    configuracao/         ConfiguracaoAtual (config em uso) + ConfiguracaoViewModel + tela
    totem/                PonteTotem (roteador da ponte JS), TotemViewModel, TotemView, canto secreto, indisponível
    manutencao/           ManutencaoViewModel, tela, diálogo de PIN

android/app/src/main/kotlin/org/casavivachurg/casaviva_totem/
  App.kt                  Application: handler de erro inesperado (sai do modo cliente + trava)
  BootReceiver.kt         abre a casca no BOOT_COMPLETED
  MainActivity.kt         FlutterActivity, FLAG_KEEP_SCREEN_ON, registra o TotemPlugin
  TotemPlugin.kt          MethodChannel `casaviva/totem` (despacha; SDK bloqueante em thread própria)
  Kiosk.kt                Platform2, CustomerMode, Lockscreen, EmployeeConnector
  Impressora.kt           PrinterConnector + ImagePrintJob
  CupomRenderer.kt        cupom -> Bitmap 576px (texto mono, colunas, linha, QR com zxing)
  PagamentoSitef.kt       startActivityForResult + retorno
  SitefContrato.kt        ÚNICO lugar com nomes de extras/action/modalidade do SiTef
```

Sem go_router: são três telas; a raiz troca Configuração/Totem por `configuracaoAtualProvider` e a Manutenção é empilhada com `Navigator.push`. O `WebViewController` mora na `TotemView` (objeto de plataforma); as decisões (quando recarregar, fase da página) ficam no `TotemViewModel`.

## Contrato da ponte JS <-> casca (FONTE DA VERDADE)

O servidor é escrito com base nisto. Mudou aqui, muda a página no mesmo dia.

- A casca injeta o JavaScriptChannel **`TotemNativo`**. A página chama `TotemNativo.postMessage(JSON.stringify({id, acao, dados}))`, `id` = string única gerada pela página.
- A casca **sempre** responde executando `window.__totemResposta(id, ok, resultado)`: `ok` booleano, `resultado` objeto JSON; em erro `ok=false` e `resultado = {mensagem}`. Vale para ação desconhecida, dados inválidos e totem ainda iniciando. Mensagem que nem é JSON (ou sem `id`) responde com `id = ""`.
- Ao terminar de carregar cada página (sem erro), a casca executa `window.__totemPronto && window.__totemPronto({versao, simulado})`.
- Ações:
  - **`estado`** -> `{versao, simulado, clover, modoCliente, impressoraOk, idAparelho}` (`impressoraOk` é sempre `true` no simulado; `idAparelho` = ANDROID_ID).
  - **`pagar`** `{idTransacao: string, valorCentavos: int > 0, forma: "pix"|"debito"|"credito", parcelas?: int >= 1, descricao?: string}` -> `{status: "aprovado"|"recusado"|"cancelado"|"erro", mensagem, idTransacao, forma, valorCentavos, nsuSitef, nsuHost, codigoAutorizacao, bandeira, rede, parcelas, viaCliente, dadosBrutos: {todos os extras devolvidos pelo SiTef}}`.
    - `ok=true` sempre que houve tentativa (inclusive recusado/cancelado/erro do SiTef); `ok=false` só para dados inválidos ou outro pagamento em andamento (um por vez).
    - **Aprovado é gravado na lista local de pendentes ANTES de responder** à página.
    - `idTransacao` que já está nos pendentes **não cobra de novo**: devolve o resultado guardado (página recarregou e repetiu o pedido).
  - **`pagamentosPendentes`** -> `{pagamentos: [<mesmo objeto do pagar>]}` (aprovados ainda não confirmados). A página deve chamar ao carregar e registrar no servidor o que sobrou.
  - **`confirmarPagamento`** `{idTransacao}` -> `{}`: remove da lista local (confirmar id que não está lá não é erro).
  - **`imprimir`** `{largura?: 48, itens: [...]}` -> `{}`. Itens: `{tipo:"texto", texto, alinhamento:"esquerda"|"centro"|"direita", tamanho:"normal"|"grande"|"enorme", negrito}`, `{tipo:"colunas", esquerda, direita, negrito}`, `{tipo:"linha"}`, `{tipo:"espaco", linhas}`, `{tipo:"qrcode", valor, tamanho?}` (px, padrão 300), `{tipo:"corte"}`. `largura` = colunas de caractere normal (grande = 1,5x, enorme = 2x).
  - **`som`** `{tipo: "sucesso"|"erro"|"aviso"}` -> `{}` (bip nativo curto; falha de som nunca vira erro).
- Confirmação SiTef (`COMP_DADOS_CONF`): o `confirmarPagamento` da ponte é só "a página registrou no servidor", não a confirmação da transação no SiTef. Pelo que se sabe, o Sales App confirma sozinho; `COMP_DADOS_CONF` vem em `dadosBrutos` (e o Kotlin marca `temConfirmacao`). Se a homologação exigir confirmação/desfazimento manual, o lugar é `PagamentoSitef.kt`/`SitefContrato.kt` (novo intent com esse dado), disparado no `confirmarPagamento` da `PonteTotem` antes de remover da lista.

## Exigências da Clover e onde estão

| Exigência | Onde |
|---|---|
| Abrir no boot (`BOOT_COMPLETED` + `RECEIVE_BOOT_COMPLETED`, `FLAG_ACTIVITY_NEW_TASK`) | `BootReceiver.kt`, `AndroidManifest.xml` |
| Destravar sozinho: `unlockDefault()` se `EmployeeConnector.getEmployee(DEFAULT_EMPLOYEE_ID)` existe, senão `unlock(idFuncionario)` configurado | `Kiosk.destravar()`, chamado por `TotemViewModel` (`iniciarKiosk`) ao abrir o totem |
| Modo cliente (`CustomerMode.enable/disable/getState`) | `Kiosk.kt`; ligado ao abrir o totem e ao voltar da Manutenção |
| Tela sempre acesa (`FLAG_KEEP_SCREEN_ON`) | `MainActivity.onCreate` |
| Tela de descanso | é da página web; a casca recarrega por inatividade (30 min sem toque, sem pagamento aberto) e se o JavaScript parar de responder (vigia a cada 60s, 10s de limite) |
| Erro inesperado: `CustomerMode.disable` + `Lockscreen.lock()` e repassa ao handler padrão | `App.kt` (Kotlin); `main.dart` (`FlutterError.onError` e `PlatformDispatcher.onError` chamam `travar`) |
| 5 toques no canto superior direito (~3s) | `CantoSecreto` (72x72 sobre a WebView) -> alterna o modo cliente e pede o PIN da Manutenção |
| Identificar o kiosk: `Platform2.isClover() && supportsFeature(CUSTOMER_ONLY)` | `Kiosk.ehKiosk` |

Decisões:
- Fora de um Clover tudo que é Clover é no-op e a casca fica em **modo simulado** (`simulado = config.simular || !clover`): pagamento aprovado falso depois de 2s (`ServicoPagamento`), impressão só no log (`ServicoImpressao.textoDoCupom`).
- Erro de desenho do Flutter (`library == 'rendering library'`, ex.: overflow) **não** trava o totem: é cosmético.
- Os 5 toques alternam o modo cliente antes do PIN (o suporte Clover não tem o PIN). PIN errado/cancelado não religa: quem sair por engano volta reiniciando ou pela Manutenção ("Voltar ao totem" religa).
- Navegação só no host da URL configurada (quadro principal); outros hosts são bloqueados. `http` só funciona no build debug (`usesCleartextTraffic` no manifest de debug).
- Página principal com erro de rede ou HTTP 5xx -> tela nativa "Temporariamente indisponível", nova tentativa a cada 15s (recarrega a URL configurada).
- Configuração inteira (inclui PIN e CNPJs) e pagamentos pendentes ficam em `flutter_secure_storage`.
- O SDK Clover 341 pede `gson` "strictly 2.9.1", que conflita com o `tink` do `flutter_secure_storage`; o gson do SDK é excluído e entra o 2.13.2 (`android/app/build.gradle.kts`).

## Proteções do pagamento (varredura 2026-11-28)

- **Retorno órfão**: `PagamentoSitef.kt` grava a transação em andamento (SharedPreferences `casaviva_totem_pagamento`) antes de abrir o SiTef; se o retorno chegar sem ninguém esperando (tela recriada/processo morto), guarda `{pedido, retorno}` e o Dart o absorve em `pagamentosPendentes` (`PonteTotem._absorverOrfao`, aprovado entra na lista). Método `retornoOrfao` no canal.
- Falha ao gravar um aprovado (keystore) tenta 3 vezes e responde o aprovado à página mesmo assim. Escritas da lista de pendentes em fila; conteúdo ilegível é copiado para `pagamentos_pendentes_ilegivel_<ms>` antes de ser sobrescrito.
- `CODRESP` aprovado = qualquer valor que vire 0 (`0`, `00`, `000`).
- As páginas (cafeteria e dízimo) nunca oferecem nova cobrança enquanto houver aprovado guardado que o servidor não recebeu (etapa `pendente`).

## Pendências (a confirmar com a Clover / Software Express)

- **Versão do SDK** `com.clover.sdk:clover-android-sdk` (fixada em 341, a mais recente do Maven Central em 2026-11) e se o gson 2.13 é aceito.
- **Nomes dos extras do SiTef** (envio e retorno), formato do `numeroCupom`, `transacoesHabilitadas` (hoje vazio) e se `RESULT_CANCELED` pode vir com `CODRESP` de recusa.
- **Modalidade do Pix** (hoje "122").
- **Confirmação da transação** (`COMP_DADOS_CONF`): automática ou manual.
- **Papel da impressora**: 80mm/576px suposto em `CupomRenderer.LARGURA_PX`; corte automático ao fim do trabalho.
- **Publicação**: loja Clover (app privado/semi-integrado) ou instalação direta; assinatura de release (hoje assina com a chave de debug).
- **Permissão Employee Read** no app do painel Clover (sem ela o destravamento cai no funcionário de reserva).
- Abertura no boot no Android 10 depende de o Clover liberar início de activity em segundo plano (é o que o guia manda fazer).
- Orientação: travada em retrato (`screenOrientation="portrait"`); conferir no aparelho de 24". A tela de 8" não é usada pela casca.
- Nada foi testado num aparelho Clover de verdade.

## Comandos

```bash
flutter pub get
dart run build_runner build
flutter analyze          # manter 0 problemas
flutter test
flutter build apk --debug
```

Testes (`test/`, fakes manuais em `test/helpers/fakes.dart`, como no app): `ConfiguracaoViewModel` (validação, gravação, PIN mantido na reconfiguração) e `PonteTotem` (JSON inválido, ação desconhecida, estado, pagamento persistido, idempotência, pendentes/confirmar, simulado, impressão).

## Idioma, comentários e Git

- Texto ao usuário em pt-BR. Dartdoc (`///`) em toda classe pública; KDoc nas classes Kotlin.
- **Nunca usar o travessão** em código (Dart ou Kotlin); hífen simples. Exceção: Markdown.
- **Git: sem atribuição de IA** (nada de `Co-Authored-By`, "Generated with" ou menção a Claude/IA em commit, PR ou código).
