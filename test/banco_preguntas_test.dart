import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_mexicano/dominio/banco_preguntas.dart';
import 'package:quiz_mexicano/dominio/pregunta.dart';

void main() {
  test('el banco trae al menos 10 preguntas', () {
    expect(BancoPreguntas().total, greaterThanOrEqualTo(10));
  });

  test('tomar(10) regresa 10 preguntas sin repetir', () {
    final preguntas = BancoPreguntas().tomar(10, random: Random(7));
    expect(preguntas.length, 10);
    expect(preguntas.map((p) => p.texto).toSet().length, 10);
  });

  test('no permite pedir más preguntas de las que hay', () {
    final banco = BancoPreguntas();
    expect(() => banco.tomar(banco.total + 1), throwsArgumentError);
    expect(() => banco.tomar(0), throwsArgumentError);
  });

  test('con la misma semilla el orden es el mismo', () {
    final banco = BancoPreguntas();
    final a = banco.tomar(5, random: Random(1)).map((p) => p.texto).toList();
    final b = banco.tomar(5, random: Random(1)).map((p) => p.texto).toList();
    expect(a, b);
  });

  test('acepta un banco propio', () {
    final banco = BancoPreguntas([
      Pregunta(texto: 'a', opciones: ['1', '2', '3', '4'], indiceCorrecto: 0),
    ]);
    expect(banco.total, 1);
    expect(banco.tomar(1).single.texto, 'a');
  });
}
