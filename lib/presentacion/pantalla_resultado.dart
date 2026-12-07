import 'package:flutter/material.dart';

import '../dominio/marcador.dart';

class PantallaResultado extends StatelessWidget {
  const PantallaResultado({
    super.key,
    required this.marcador,
    required this.onJugarOtraVez,
  });

  final Marcador marcador;
  final VoidCallback onJugarOtraVez;

  @override
  Widget build(BuildContext context) {
    final ganador = marcador.ganador;
    final titulo = ganador == null
        ? '¡Empate!'
        : '¡Ganó ${marcador.nombres[ganador]}!';

    return Scaffold(
      backgroundColor: const Color(0xFF1B1B2F),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.emoji_events, size: 96, color: Colors.amber),
              const SizedBox(height: 16),
              Text(
                titulo,
                key: const Key('titulo_resultado'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${marcador.nombres[0]} ${marcador.puntos(0)}  -  '
                '${marcador.puntos(1)} ${marcador.nombres[1]}',
                style: const TextStyle(color: Colors.white70, fontSize: 20),
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                key: const Key('jugar_otra_vez'),
                style: FilledButton.styleFrom(backgroundColor: const Color(0xFFCE1126)),
                onPressed: onJugarOtraVez,
                icon: const Icon(Icons.replay),
                label: const Text('Jugar otra vez'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
