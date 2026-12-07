/// Puntos de los dos jugadores.
class Marcador {
  Marcador(String jugador1, String jugador2)
      : nombres = List.unmodifiable([
          _limpiar(jugador1, 'Jugador 1'),
          _limpiar(jugador2, 'Jugador 2'),
        ]);

  final List<String> nombres;
  final List<int> _puntos = [0, 0];

  static String _limpiar(String nombre, String porDefecto) {
    final limpio = nombre.trim();
    return limpio.isEmpty ? porDefecto : limpio;
  }

  int puntos(int jugador) => _puntos[jugador];

  void sumarPunto(int jugador) {
    if (jugador != 0 && jugador != 1) {
      throw ArgumentError('El jugador debe ser 0 o 1');
    }
    _puntos[jugador]++;
  }

  bool get empate => _puntos[0] == _puntos[1];

  /// Índice del jugador con más puntos, o null si hay empate.
  int? get ganador {
    if (empate) return null;
    return _puntos[0] > _puntos[1] ? 0 : 1;
  }

  String get texto => '${_puntos[0]} - ${_puntos[1]}';
}
