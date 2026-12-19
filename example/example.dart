import 'package:codigo_de_barras_br/codigo_de_barras_br.dart';

void main() {
  // Dígito verificador a partir dos 12 primeiros dígitos do EAN-13.
  print(digitoVerificadorEan13('789100031550')); // 7

  // Validação do código completo.
  print(ean13Valido('7891000315507')); // true
  print(ean13Valido('7891000315508')); // false

  // EAN-8, para embalagens pequenas.
  print(digitoVerificadorEan8('9638507')); // 4
  print(ean8Valido('96385074')); // true
}
