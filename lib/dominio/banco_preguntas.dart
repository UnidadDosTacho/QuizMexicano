import 'dart:math';

import 'pregunta.dart';

/// Preguntas de cultura mexicana guardadas dentro de la app (sin internet).
class BancoPreguntas {
  BancoPreguntas([List<Pregunta>? preguntas])
      : preguntas = List.unmodifiable(preguntas ?? _preguntasMexicanas);

  final List<Pregunta> preguntas;

  int get total => preguntas.length;

  /// Regresa [cantidad] preguntas distintas en orden aleatorio.
  List<Pregunta> tomar(int cantidad, {Random? random}) {
    if (cantidad < 1) {
      throw ArgumentError('Se necesita al menos una pregunta');
    }
    if (cantidad > total) {
      throw ArgumentError('Solo hay $total preguntas en el banco');
    }
    final mezcladas = List<Pregunta>.of(preguntas)..shuffle(random ?? Random());
    return mezcladas.take(cantidad).toList();
  }
}

final List<Pregunta> _preguntasMexicanas = [
  Pregunta(
    texto: '¿En qué ciudad dio el Grito de Independencia Miguel Hidalgo?',
    opciones: ['Querétaro', 'Dolores', 'Guanajuato', 'San Miguel'],
    indiceCorrecto: 1,
    categoria: 'Historia',
  ),
  Pregunta(
    texto: '¿En qué año inició la Independencia de México?',
    opciones: ['1810', '1821', '1910', '1847'],
    indiceCorrecto: 0,
    categoria: 'Historia',
  ),
  Pregunta(
    texto: '¿En qué año inició la Revolución Mexicana?',
    opciones: ['1810', '1857', '1910', '1917'],
    indiceCorrecto: 2,
    categoria: 'Historia',
  ),
  Pregunta(
    texto: '¿Quién fue el primer presidente indígena de México?',
    opciones: ['Benito Juárez', 'Porfirio Díaz', 'Lázaro Cárdenas', 'Guadalupe Victoria'],
    indiceCorrecto: 0,
    categoria: 'Historia',
  ),
  Pregunta(
    texto: '¿Qué animal aparece en el escudo nacional devorando una serpiente?',
    opciones: ['Halcón', 'Jaguar', 'Águila', 'Quetzal'],
    indiceCorrecto: 2,
    categoria: 'Símbolos',
  ),
  Pregunta(
    texto: '¿Cuál es la capital del estado de Guanajuato?',
    opciones: ['León', 'Celaya', 'Irapuato', 'Guanajuato'],
    indiceCorrecto: 3,
    categoria: 'Geografía',
  ),
  Pregunta(
    texto: '¿Cuál es el volcán más alto de México?',
    opciones: ['Popocatépetl', 'Pico de Orizaba', 'Iztaccíhuatl', 'Nevado de Toluca'],
    indiceCorrecto: 1,
    categoria: 'Geografía',
  ),
  Pregunta(
    texto: '¿Cuántos estados tiene México?',
    opciones: ['30', '31', '32', '33'],
    indiceCorrecto: 2,
    categoria: 'Geografía',
  ),
  Pregunta(
    texto: '¿Qué río marca gran parte de la frontera entre México y Estados Unidos?',
    opciones: ['Río Bravo', 'Río Lerma', 'Río Usumacinta', 'Río Balsas'],
    indiceCorrecto: 0,
    categoria: 'Geografía',
  ),
  Pregunta(
    texto: '¿De qué estado es originario el mole poblano?',
    opciones: ['Oaxaca', 'Puebla', 'Tlaxcala', 'Veracruz'],
    indiceCorrecto: 1,
    categoria: 'Comida',
  ),
  Pregunta(
    texto: '¿Con qué grano se hacen las tortillas tradicionales?',
    opciones: ['Trigo', 'Arroz', 'Maíz', 'Cebada'],
    indiceCorrecto: 2,
    categoria: 'Comida',
  ),
  Pregunta(
    texto: '¿Qué artesanía es famosa en Dolores Hidalgo?',
    opciones: ['Talavera', 'Barro negro', 'Alebrijes', 'Plata'],
    indiceCorrecto: 0,
    categoria: 'Tradiciones',
  ),
  Pregunta(
    texto: '¿Qué cantante y compositor nació en Dolores Hidalgo?',
    opciones: ['Pedro Infante', 'Juan Gabriel', 'José Alfredo Jiménez', 'Javier Solís'],
    indiceCorrecto: 2,
    categoria: 'Cultura',
  ),
  Pregunta(
    texto: '¿Qué flor se usa en los altares de Día de Muertos?',
    opciones: ['Rosa', 'Cempasúchil', 'Girasol', 'Nochebuena'],
    indiceCorrecto: 1,
    categoria: 'Tradiciones',
  ),
  Pregunta(
    texto: '¿Qué día se celebra la Independencia de México?',
    opciones: ['5 de mayo', '20 de noviembre', '16 de septiembre', '2 de noviembre'],
    indiceCorrecto: 2,
    categoria: 'Tradiciones',
  ),
  Pregunta(
    texto: '¿Qué pintora mexicana es famosa por sus autorretratos?',
    opciones: ['Frida Kahlo', 'Remedios Varo', 'María Izquierdo', 'Leonora Carrington'],
    indiceCorrecto: 0,
    categoria: 'Cultura',
  ),
  Pregunta(
    texto: '¿Qué cultura construyó Chichén Itzá?',
    opciones: ['Azteca', 'Olmeca', 'Maya', 'Tolteca'],
    indiceCorrecto: 2,
    categoria: 'Historia',
  ),
  Pregunta(
    texto: '¿Cómo se llamaba la capital de los mexicas?',
    opciones: ['Teotihuacán', 'Tenochtitlan', 'Tula', 'Monte Albán'],
    indiceCorrecto: 1,
    categoria: 'Historia',
  ),
  Pregunta(
    texto: '¿Qué instrumento no puede faltar en un mariachi tradicional?',
    opciones: ['Guitarrón', 'Acordeón', 'Saxofón', 'Batería'],
    indiceCorrecto: 0,
    categoria: 'Cultura',
  ),
  Pregunta(
    texto: '¿En qué estado está la zona arqueológica de Palenque?',
    opciones: ['Yucatán', 'Oaxaca', 'Campeche', 'Chiapas'],
    indiceCorrecto: 3,
    categoria: 'Geografía',
  ),
];
