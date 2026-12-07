import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_mexicano/dominio/pregunta.dart';
import 'package:quiz_mexicano/presentacion/duelo_viewmodel.dart';

List<Pregunta> preguntasDePrueba() => [
      Pregunta(texto: 'P1', opciones: ['a', 'b', 'c', 'd'], indiceCorrecto: 0),
      Pregunta(texto: 'P2', opciones: ['a', 'b', 'c', 'd'], indiceCorrecto: 3),
    ];

void main() {
  late DueloViewModel vm;

  setUp(() {
    vm = DueloViewModel(jugador1: 'Ana', jugador2: 'Beto', preguntas: preguntasDePrueba());
  });

  test('empieza en la primera pregunta con marcador 0 - 0', () {
    expect(vm.numeroPregunta, 1);
    expect(vm.totalPreguntas, 2);
    expect(vm.preguntaActual.texto, 'P1');
    expect(vm.marcador.texto, '0 - 0');
    expect(vm.terminado, isFalse);
  });

  test('un acierto suma un punto y avisa a la vista', () {
    var avisos = 0;
    vm.addListener(() => avisos++);
    vm.responder(1, 0);
    expect(vm.marcador.texto, '0 - 1');
    expect(avisos, 1);
  });

  test('un error no suma puntos', () {
    vm.responder(0, 2);
    expect(vm.marcador.texto, '0 - 0');
    expect(vm.ronda.estaBloqueado(0), isTrue);
  });

  test('no avanza si la ronda no ha terminado', () {
    vm.siguiente();
    expect(vm.numeroPregunta, 1);
  });

  test('avanza a la siguiente pregunta cuando alguien acierta', () {
    vm.responder(0, 0);
    vm.siguiente();
    expect(vm.numeroPregunta, 2);
    expect(vm.preguntaActual.texto, 'P2');
    expect(vm.ronda.ganador, isNull);
  });

  test('después de la última pregunta la partida termina', () {
    vm.responder(0, 0);
    vm.siguiente();
    vm.responder(1, 0);
    vm.responder(0, 3);
    vm.siguiente();
    expect(vm.terminado, isTrue);
    expect(vm.marcador.ganador, 0);
  });

  test('no acepta una partida sin preguntas', () {
    expect(
      () => DueloViewModel(jugador1: 'a', jugador2: 'b', preguntas: []),
      throwsArgumentError,
    );
  });
}
