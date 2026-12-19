# codigo_de_barras_br

Calcule e valide o dígito verificador de códigos de barras **EAN-13** e **EAN-8** em Dart, sem nenhuma dependência. Útil para conferir códigos digitados em formulários, montar dados de teste e validar importações de catálogos antes de salvar no banco.

## Instalação

```yaml
dependencies:
  codigo_de_barras_br: ^1.0.0
```

## Uso

```dart
import 'package:codigo_de_barras_br/codigo_de_barras_br.dart';

void main() {
  // Dígito verificador a partir dos 12 primeiros dígitos
  print(digitoVerificadorEan13('789100031550')); // 7

  // Validação do código completo
  print(ean13Valido('7891000315507')); // true
  print(ean13Valido('7891000315508')); // false

  // EAN-8, para embalagens pequenas
  print(digitoVerificadorEan8('9638507')); // 4
  print(ean8Valido('96385074')); // true
}
```

Espaços e hífens são ignorados, então um código digitado como `789 1000-315507` também é aceito. As funções de cálculo lançam `ArgumentError` quando a entrada não tem exatamente 12 (EAN-13) ou 7 (EAN-8) dígitos; as de validação simplesmente devolvem `false` para qualquer entrada fora do formato.

## Como funciona

O algoritmo é o padrão GS1. A partir do dígito mais à direita (sem contar o verificador), os dígitos são multiplicados alternadamente por 3 e por 1. O dígito verificador é o número que, somado a esse total, o leva ao próximo múltiplo de 10. É essa conta que permite a um leitor perceber um dígito trocado na digitação.

Um aviso importante: a validação é apenas matemática. Ela confirma que o dígito verificador combina com os demais dígitos, mas não confirma que o código esteja registrado ou pertença a algum produto. Para vender um produto de verdade, o GTIN precisa ser registrado junto à GS1; códigos montados para teste servem só para desenvolvimento.

Se você prefere ver o código desenhado, baixar a imagem e testar a leitura com o celular antes de programar, pode [gerar código de barras EAN-13 online](https://utiliprobr.com/gerador-de-codigo-de-barras) gratuitamente, sem cadastro.

## Licença

MIT
