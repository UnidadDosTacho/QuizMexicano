import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_mexicano/dominio/marcador.dart';

void main() {
  test('empieza 0 - 0 y en empate', () {
    final m = Marcador('Ana', 'Beto');
    expect(m.texto, '0 - 0');
    expect(m.empate, isTrue);
    expect(m.ganador, isNull);
  });

  test('suma puntos a cada jugador', () {
    final m = Marcador('Ana', 'Beto')
      ..sumarPunto(0)
      ..sumarPunto(1)
      ..sumarPunto(1);
    expect(m.puntos(0), 1);
    expect(m.puntos(1), 2);
    expect(m.texto, '1 - 2');
  });

  test('el que tiene más puntos es el ganador', () {
    final m = Marcador('Ana', 'Beto')..sumarPunto(0);
    expect(m.ganador, 0);
    expect(m.empate, isFalse);
  });

  test('usa nombres por defecto si vienen vacíos', () {
    final m = Marcador('  ', '');
    expect(m.nombres, ['Jugador 1', 'Jugador 2']);
  });

  test('quita espacios sobrantes de los nombres', () {
    expect(Marcador(' Ana ', 'Beto').nombres.first, 'Ana');
  });

  test('solo existen los jugadores 0 y 1', () {
    expect(() => Marcador('a', 'b').sumarPunto(5), throwsArgumentError);
  });
}
