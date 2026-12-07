import 'package:flutter/foundation.dart';

import '../dominio/marcador.dart';
import '../dominio/pregunta.dart';
import '../dominio/ronda.dart';

/// Controla la partida: qué pregunta va, quién contestó y el marcador.
class DueloViewModel extends ChangeNotifier {
  DueloViewModel({
    required String jugador1,
    required String jugador2,
    required List<Pregunta> preguntas,
  })  : _preguntas = List.unmodifiable(preguntas),
        marcador = Marcador(jugador1, jugador2) {
    if (preguntas.isEmpty) {
      throw ArgumentError('La partida necesita al menos una pregunta');
    }
    _ronda = Ronda(_preguntas.first);
  }

  final List<Pregunta> _preguntas;
  final Marcador marcador;
  late Ronda _ronda;
  int _indice = 0;
  bool _terminado = false;

  Ronda get ronda => _ronda;
  Pregunta get preguntaActual => _ronda.pregunta;
  int get numeroPregunta => _indice + 1;
  int get totalPreguntas => _preguntas.length;
  bool get terminado => _terminado;
  bool get esUltima => _indice == _preguntas.length - 1;

  void responder(int jugador, int opcion) {
    if (_terminado) return;
    final resultado = _ronda.responder(jugador, opcion);
    if (resultado == ResultadoRespuesta.ignorada) return;
    if (resultado == ResultadoRespuesta.acierto) {
      marcador.sumarPunto(jugador);
    }
    notifyListeners();
  }

  /// Pasa a la siguiente pregunta. Solo funciona cuando la ronda terminó.
  void siguiente() {
    if (_terminado || !_ronda.terminada) return;
    if (esUltima) {
      _terminado = true;
    } else {
      _indice++;
      _ronda = Ronda(_preguntas[_indice]);
    }
    notifyListeners();
  }
}
