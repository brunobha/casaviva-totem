import 'package:casaviva_totem/core/providers.dart';
import 'package:casaviva_totem/data/models/totem_config.dart';
import 'package:casaviva_totem/data/repositories/configuracao_repository.dart';
import 'package:casaviva_totem/features/configuracao/viewmodels/configuracao_atual.dart';
import 'package:casaviva_totem/features/configuracao/viewmodels/configuracao_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  late FakeArmazenamento armazenamento;
  late ProviderContainer container;

  Future<void> montar() async {
    container = ProviderContainer(
      overrides: [armazenamentoProvider.overrideWithValue(armazenamento)],
    );
    container.listen(configuracaoViewModelProvider, (_, _) {});
    await container.read(configuracaoAtualProvider.future);
  }

  setUp(() => armazenamento = FakeArmazenamento());
  tearDown(() => container.dispose());

  ConfiguracaoState estado() => container.read(configuracaoViewModelProvider);
  ConfiguracaoViewModel vm() =>
      container.read(configuracaoViewModelProvider.notifier);

  const formValido = FormConfiguracao(
    url: 'https://cafeteria.exemplo.com.br/totem/AbC123',
    pin: '1234',
    pinConfirmacao: '1234',
    empresaSitef: '00000000',
    enderecoSitef: '10.0.0.5',
    cnpjEstabelecimento: '12.345.678/0001-90',
    cnpjAutomacao: '98765432000110',
  );

  test('campos inválidos viram erro no campo e nada é gravado', () async {
    await montar();
    await vm().salvar(
      const FormConfiguracao(
        url: 'cafeteria',
        pin: '12',
        pinConfirmacao: '12',
        cnpjEstabelecimento: '123',
      ),
    );
    expect(
      estado().erros.keys,
      containsAll(<String>[
        'url',
        'pin',
        'empresaSitef',
        'enderecoSitef',
        'cnpjEstabelecimento',
        'cnpjAutomacao',
      ]),
    );
    expect(armazenamento.dados, isEmpty);
  });

  test('confirmação de PIN diferente é recusada', () async {
    await montar();
    await vm().salvar(
      const FormConfiguracao(
        url: 'https://x.com/t/1',
        pin: '1234',
        pinConfirmacao: '4321',
        simular: true,
      ),
    );
    expect(estado().erros, {
      'pinConfirmacao': 'A confirmação não confere com o PIN.',
    });
  });

  test('simulado dispensa os campos do SiTef', () async {
    await montar();
    await vm().salvar(
      const FormConfiguracao(
        url: 'https://x.com/t/1',
        pin: '123456',
        pinConfirmacao: '123456',
        simular: true,
      ),
    );
    expect(estado().erros, isEmpty);
    expect(estado().salvo, isTrue);
  });

  test('salva com CNPJ só em dígitos e publica a configuração', () async {
    await montar();
    await vm().salvar(formValido);

    expect(estado().salvo, isTrue);
    final atual = container.read(configuracaoAtualProvider).value!;
    expect(atual.cnpjEstabelecimento, '12345678000190');
    expect(atual.operador, '0001');
    expect(atual.host, 'cafeteria.exemplo.com.br');
    final relido = await ConfiguracaoRepository(armazenamento).carregar();
    expect(relido, atual);
  });

  test('reconfigurar com PIN em branco mantém o PIN atual', () async {
    await ConfiguracaoRepository(armazenamento)
        .salvar(const TotemConfig(url: 'https://antigo.com/t/1', pin: '9999'));
    await montar();
    await vm().salvar(
      const FormConfiguracao(
        url: 'https://novo.com/t/2',
        pin: '',
        pinConfirmacao: '',
        simular: true,
      ),
    );
    final atual = container.read(configuracaoAtualProvider).value!;
    expect(atual.pin, '9999');
    expect(atual.url, 'https://novo.com/t/2');
  });
}
