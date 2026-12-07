import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_mexicano/dominio/pregunta.dart';
import 'package:quiz_mexicano/dominio/ronda.dart';

void main() {
  late Ronda ronda;

  setUp(() {
    ronda = Ronda(Pregunta(
      texto: '¿Qué flor se usa en Día de Muertos?',
      opciones: ['Rosa', 'Cempasúchil', 'Girasol', 'Nochebuena'],
      indiceCorrecto: 1,
    ));
  });

  test('el primero que acierta gana la ronda', () {
    expect(ronda.responder(1, 1), ResultadoRespuesta.acierto);
    expect(ronda.ganador, 1);
    expect(ronda.terminada, isTrue);
  });

  test('después de un acierto, el otro jugador ya no cuenta', () {
    ronda.responder(0, 1);
    expect(ronda.responder(1, 1), ResultadoRespuesta.ignorada);
    expect(ronda.ganador, 0);
  });

  test('quien se equivoca queda bloqueado', () {
    expect(ronda.responder(0, 2), ResultadoRespuesta.error);
    expect(ronda.estaBloqueado(0), isTrue);
    expect(ronda.responder(0, 1), ResultadoRespuesta.ignorada);
    expect(ronda.terminada, isFalse);
  });

  test('si uno falla, el otro todavía puede ganar', () {
    ronda.responder(0, 3);
    expect(ronda.responder(1, 1), ResultadoRespuesta.acierto);
    expect(ronda.ganador, 1);
  });

  test('si los dos fallan, la ronda termina sin ganador', () {
    ronda.responder(0, 0);
    ronda.responder(1, 2);
    expect(ronda.terminada, isTrue);
    expect(ronda.ganador, isNull);
  });

  test('recuerda qué opción eligió cada jugador', () {
    ronda.responder(0, 2);
    expect(ronda.opcionElegida(0), 2);
    expect(ronda.opcionElegida(1), isNull);
  });

  test('solo existen los jugadores 0 y 1', () {
    expect(() => ronda.responder(2, 1), throwsArgumentError);
  });
}
