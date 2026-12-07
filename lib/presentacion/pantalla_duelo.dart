import 'package:flutter/material.dart';

import 'duelo_viewmodel.dart';
import 'pantalla_resultado.dart';

const coloresOpciones = [
  Color(0xFFE53935), // rojo
  Color(0xFF1E88E5), // azul
  Color(0xFFFFB300), // amarillo
  Color(0xFF43A047), // verde
];

/// Pantalla dividida: el jugador 2 arriba (volteado) y el jugador 1 abajo.
class PantallaDuelo extends StatelessWidget {
  const PantallaDuelo({super.key, required this.viewModel});

  final DueloViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        if (viewModel.terminado) {
          return PantallaResultado(
            marcador: viewModel.marcador,
            onJugarOtraVez: () => Navigator.of(context).pop(),
          );
        }
        return Scaffold(
          backgroundColor: const Color(0xFF1B1B2F),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: RotatedBox(
                    quarterTurns: 2,
                    child: PanelJugador(viewModel: viewModel, jugador: 1),
                  ),
                ),
                _BarraCentral(viewModel: viewModel),
                Expanded(child: PanelJugador(viewModel: viewModel, jugador: 0)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _BarraCentral extends StatelessWidget {
  const _BarraCentral({required this.viewModel});

  final DueloViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final m = viewModel.marcador;
    return Container(
      color: const Color(0xFF006847),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Text(
            '${viewModel.numeroPregunta}/${viewModel.totalPreguntas}',
            style: const TextStyle(color: Colors.white70),
          ),
          Expanded(
            child: Text(
              '${m.nombres[0]}  ${m.texto}  ${m.nombres[1]}',
              key: const Key('marcador'),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (viewModel.ronda.terminada)
            FilledButton(
              key: const Key('siguiente'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF006847),
              ),
              onPressed: viewModel.siguiente,
              child: Text(viewModel.esUltima ? 'Ver ganador' : 'Siguiente'),
            ),
        ],
      ),
    );
  }
}

class PanelJugador extends StatelessWidget {
  const PanelJugador({super.key, required this.viewModel, required this.jugador});

  final DueloViewModel viewModel;
  final int jugador;

  String get _estado {
    final ronda = viewModel.ronda;
    if (ronda.ganador == jugador) return '¡Ganaste el punto!';
    if (ronda.ganador != null) return 'Te ganaron';
    if (ronda.estaBloqueado(jugador)) return 'Fallaste';
    if (ronda.terminada) return 'Nadie acertó';
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final pregunta = viewModel.preguntaActual;
    final ronda = viewModel.ronda;
    final bloqueado = ronda.terminada || ronda.estaBloqueado(jugador);

    Widget boton(int i) {
      var color = coloresOpciones[i];
      if (ronda.terminada) {
        color = pregunta.esCorrecta(i) ? Colors.green.shade700 : Colors.grey.shade700;
      } else if (ronda.opcionElegida(jugador) == i) {
        color = Colors.grey.shade800;
      }
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: ElevatedButton(
            key: Key('j${jugador}_op$i'),
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              disabledBackgroundColor: color,
              disabledForegroundColor: Colors.white70,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: bloqueado ? null : () => viewModel.responder(jugador, i),
            child: Text(
              pregunta.opciones[i],
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                viewModel.marcador.nombres[jugador],
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Text(_estado, style: const TextStyle(color: Colors.amberAccent)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            pregunta.texto,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontSize: 17),
          ),
          const SizedBox(height: 6),
          Expanded(child: Row(children: [boton(0), boton(1)])),
          Expanded(child: Row(children: [boton(2), boton(3)])),
        ],
      ),
    );
  }
}
