import 'package:codigo_de_barras_br/codigo_de_barras_br.dart';
import 'package:test/test.dart';

// Todos os dígitos verificadores abaixo foram calculados por máquina
// (implementação de referência independente do algoritmo GS1), não à mão.
void main() {
  group('digitoVerificadorEan13', () {
    test('valores conhecidos', () {
      expect(digitoVerificadorEan13('789100031550'), 7);
      expect(digitoVerificadorEan13('400638133393'), 1);
      expect(digitoVerificadorEan13('590123412345'), 7);
      expect(digitoVerificadorEan13('789000000001'), 7);
      expect(digitoVerificadorEan13('123456789012'), 8);
    });

    test('ignora espaços e hífens', () {
      expect(digitoVerificadorEan13('789 1000-31550'), 7);
    });

    test('lança ArgumentError para tamanho errado ou letras', () {
      expect(() => digitoVerificadorEan13('78910003155'), throwsArgumentError);
      expect(
        () => digitoVerificadorEan13('7891000315507'),
        throwsArgumentError,
      );
      expect(() => digitoVerificadorEan13('78910003155a'), throwsArgumentError);
      expect(() => digitoVerificadorEan13(''), throwsArgumentError);
    });
  });

  group('ean13Valido', () {
    test('códigos válidos', () {
      expect(ean13Valido('7891000315507'), isTrue);
      expect(ean13Valido('4006381333931'), isTrue);
      expect(ean13Valido('5901234123457'), isTrue);
      expect(ean13Valido('7890000000017'), isTrue);
      expect(ean13Valido('1234567890128'), isTrue);
      expect(ean13Valido('789 1000-315507'), isTrue);
    });

    test('verificador errado, tamanho errado e letras', () {
      expect(ean13Valido('7891000315508'), isFalse);
      expect(ean13Valido('789100031550'), isFalse);
      expect(ean13Valido('78910003155070'), isFalse);
      expect(ean13Valido('789100031550a'), isFalse);
      expect(ean13Valido(''), isFalse);
    });

    test('trocar qualquer dígito invalida o código', () {
      const base = '7891000315507';
      for (var i = 0; i < base.length; i++) {
        final trocado = base.replaceRange(
          i,
          i + 1,
          ((int.parse(base[i]) + 1) % 10).toString(),
        );
        expect(ean13Valido(trocado), isFalse, reason: 'posição $i');
      }
    });
  });

  group('digitoVerificadorEan8', () {
    test('valores conhecidos', () {
      expect(digitoVerificadorEan8('9638507'), 4);
      expect(digitoVerificadorEan8('1234567'), 0);
      expect(digitoVerificadorEan8('7890001'), 1);
      expect(digitoVerificadorEan8('0000001'), 7);
    });

    test('lança ArgumentError para tamanho errado ou letras', () {
      expect(() => digitoVerificadorEan8('963850'), throwsArgumentError);
      expect(() => digitoVerificadorEan8('96385074'), throwsArgumentError);
      expect(() => digitoVerificadorEan8('963850a'), throwsArgumentError);
    });
  });

  group('ean8Valido', () {
    test('códigos válidos', () {
      expect(ean8Valido('96385074'), isTrue);
      expect(ean8Valido('12345670'), isTrue);
      expect(ean8Valido('78900011'), isTrue);
      expect(ean8Valido('00000017'), isTrue);
    });

    test('verificador errado, tamanho errado e letras', () {
      expect(ean8Valido('96385075'), isFalse);
      expect(ean8Valido('9638507'), isFalse);
      expect(ean8Valido('963850740'), isFalse);
      expect(ean8Valido('9638507a'), isFalse);
      expect(ean8Valido(''), isFalse);
    });
  });
}
