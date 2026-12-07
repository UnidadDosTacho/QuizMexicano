/// Una pregunta de opción múltiple con exactamente 4 opciones.
class Pregunta {
  Pregunta({
    required this.texto,
    required this.opciones,
    required this.indiceCorrecto,
    this.categoria = 'General',
  }) {
    if (opciones.length != 4) {
      throw ArgumentError('Una pregunta necesita exactamente 4 opciones');
    }
    if (indiceCorrecto < 0 || indiceCorrecto > 3) {
      throw ArgumentError('El índice correcto debe estar entre 0 y 3');
    }
  }

  final String texto;
  final List<String> opciones;
  final int indiceCorrecto;
  final String categoria;

  bool esCorrecta(int opcion) => opcion == indiceCorrecto;

  String get respuestaCorrecta => opciones[indiceCorrecto];
}
