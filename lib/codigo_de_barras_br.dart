/// Cálculo e validação do dígito verificador de códigos de barras
/// EAN-13 e EAN-8, sem dependências.
///
/// O algoritmo é o padrão GS1: a partir do dígito mais à direita
/// (sem contar o verificador), os dígitos são multiplicados
/// alternadamente por 3 e por 1; o dígito verificador é o número
/// que, somado ao total, o leva ao próximo múltiplo de 10.
///
/// A validação aqui é apenas matemática: ela confirma que o dígito
/// verificador combina com os demais dígitos, mas não confirma que
/// o código exista, esteja registrado ou pertença a algum produto.
/// Códigos de teste não substituem um GTIN registrado junto à GS1.
library;

/// Remove espaços e hífens, comuns quando o código é digitado à mão.
String _limpar(String codigo) => codigo.replaceAll(RegExp(r'[\s-]'), '');

bool _soDigitos(String s) => RegExp(r'^\d+$').hasMatch(s);

int _digitoVerificador(String digitos) {
  var soma = 0;
  for (var i = 0; i < digitos.length; i++) {
    final digito = int.parse(digitos[digitos.length - 1 - i]);
    soma += digito * (i.isEven ? 3 : 1);
  }
  return (10 - soma % 10) % 10;
}

/// Calcula o dígito verificador de um EAN-13 a partir dos 12
/// primeiros dígitos.
///
/// Espaços e hífens são ignorados. Lança [ArgumentError] se a
/// entrada, depois de limpa, não tiver exatamente 12 dígitos.
///
/// ```dart
/// digitoVerificadorEan13('789100031550'); // 7
/// ```
int digitoVerificadorEan13(String dozeDigitos) {
  final digitos = _limpar(dozeDigitos);
  if (digitos.length != 12 || !_soDigitos(digitos)) {
    throw ArgumentError.value(
      dozeDigitos,
      'dozeDigitos',
      'Esperados exatamente 12 dígitos (o EAN-13 sem o verificador).',
    );
  }
  return _digitoVerificador(digitos);
}

/// Diz se [codigo] é um EAN-13 matematicamente válido: 13 dígitos
/// com o dígito verificador correto.
///
/// Espaços e hífens são ignorados. Entradas com outro tamanho ou
/// com letras devolvem `false`, sem lançar exceção. Não confirma
/// registro nem existência do produto.
///
/// ```dart
/// ean13Valido('7891000315507'); // true
/// ean13Valido('7891000315508'); // false
/// ```
bool ean13Valido(String codigo) {
  final digitos = _limpar(codigo);
  if (digitos.length != 13 || !_soDigitos(digitos)) return false;
  return _digitoVerificador(digitos.substring(0, 12)) == int.parse(digitos[12]);
}

/// Calcula o dígito verificador de um EAN-8 a partir dos 7
/// primeiros dígitos.
///
/// Espaços e hífens são ignorados. Lança [ArgumentError] se a
/// entrada, depois de limpa, não tiver exatamente 7 dígitos.
///
/// ```dart
/// digitoVerificadorEan8('9638507'); // 4
/// ```
int digitoVerificadorEan8(String seteDigitos) {
  final digitos = _limpar(seteDigitos);
  if (digitos.length != 7 || !_soDigitos(digitos)) {
    throw ArgumentError.value(
      seteDigitos,
      'seteDigitos',
      'Esperados exatamente 7 dígitos (o EAN-8 sem o verificador).',
    );
  }
  return _digitoVerificador(digitos);
}

/// Diz se [codigo] é um EAN-8 matematicamente válido: 8 dígitos
/// com o dígito verificador correto.
///
/// Espaços e hífens são ignorados. Entradas com outro tamanho ou
/// com letras devolvem `false`, sem lançar exceção. Não confirma
/// registro nem existência do produto.
///
/// ```dart
/// ean8Valido('96385074'); // true
/// ean8Valido('96385075'); // false
/// ```
bool ean8Valido(String codigo) {
  final digitos = _limpar(codigo);
  if (digitos.length != 8 || !_soDigitos(digitos)) return false;
  return _digitoVerificador(digitos.substring(0, 7)) == int.parse(digitos[7]);
}
