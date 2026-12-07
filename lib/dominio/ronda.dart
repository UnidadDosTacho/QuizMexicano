import 'pregunta.dart';

enum ResultadoRespuesta { acierto, error, ignorada }

/// Una pregunta jugada por dos jugadores (0 y 1).
/// El primero que acierta gana; el que se equivoca queda bloqueado.
class Ronda {
  Ronda(this.pregunta);

  final Pregunta pregunta;
  int? _ganador;
  final Set<int> _bloqueados = {};
  final Map<int, int> _elegidas = {};

  int? get ganador => _ganador;

  bool estaBloqueado(int jugador) => _bloqueados.contains(jugador);

  /// Opción que eligió el jugador en esta ronda (null si no contestó).
  int? opcionElegida(int jugador) => _elegidas[jugador];

  bool get terminada => _ganador != null || _bloqueados.length == 2;

  ResultadoRespuesta responder(int jugador, int opcion) {
    if (jugador != 0 && jugador != 1) {
      throw ArgumentError('El jugador debe ser 0 o 1');
    }
    if (terminada || estaBloqueado(jugador)) {
      return ResultadoRespuesta.ignorada;
    }
    _elegidas[jugador] = opcion;
    if (pregunta.esCorrecta(opcion)) {
      _ganador = jugador;
      return ResultadoRespuesta.acierto;
    }
    _bloqueados.add(jugador);
    return ResultadoRespuesta.error;
  }
}
