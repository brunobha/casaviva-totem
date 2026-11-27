# casaviva-totem

Casca Flutter dos totens Clover Kiosk da Casa Viva. Abre em tela cheia a interface web do totem (servida pelo servidor) e oferece a ela pagamento (SiTef Sales App), impressão (impressora Clover) e estado do aparelho. Nenhuma regra de negócio mora aqui.

## Ponte para a página

```js
// pedido
TotemNativo.postMessage(JSON.stringify({ id: 'p1', acao: 'pagar',
  dados: { idTransacao: 'V123', valorCentavos: 1500, forma: 'pix' } }));

// resposta (sempre chega, inclusive em erro)
window.__totemResposta = (id, ok, resultado) => { /* ... */ };

// aviso de que a página roda dentro da casca
window.__totemPronto = ({ versao, simulado }) => { /* ... */ };
```

Ações: `estado`, `pagar`, `pagamentosPendentes`, `confirmarPagamento`, `imprimir`, `som`. Formato completo e regras em [CLAUDE.md](CLAUDE.md) (fonte da verdade).

## Uso

- Primeiro uso: tela de Configuração (endereço do totem, PIN de manutenção, dados do SiTef, opção de simular).
- Manutenção: 5 toques no canto superior direito em até 3 segundos, depois o PIN.
- Fora de um aparelho Clover tudo roda em modo simulado (pagamento aprovado falso, impressão no log).

```bash
flutter pub get && dart run build_runner build
flutter test
flutter build apk --debug
```
