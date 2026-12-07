import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_mexicano/dominio/pregunta.dart';

void main() {
  Pregunta crear({int correcta = 1}) => Pregunta(
        texto: '¿Dónde fue el Grito de Independencia?',
        opciones: ['Querétaro', 'Dolores', 'Guanajuato', 'San Miguel'],
        indiceCorrecto: correcta,
      );

  test('reconoce la respuesta correcta', () {
    expect(crear().esCorrecta(1), isTrue);
  });

  test('rechaza las respuestas incorrectas', () {
    final p = crear();
    expect(p.esCorrecta(0), isFalse);
    expect(p.esCorrecta(2), isFalse);
    expect(p.esCorrecta(3), isFalse);
  });

  test('expone el texto de la respuesta correcta', () {
    expect(crear().respuestaCorrecta, 'Dolores');
  });

  test('exige exactamente 4 opciones', () {
    expect(
      () => Pregunta(texto: 'x', opciones: ['a', 'b', 'c'], indiceCorrecto: 0),
      throwsArgumentError,
    );
  });

  test('exige un índice correcto entre 0 y 3', () {
    expect(() => crear(correcta: 4), throwsArgumentError);
    expect(() => crear(correcta: -1), throwsArgumentError);
  });
}
