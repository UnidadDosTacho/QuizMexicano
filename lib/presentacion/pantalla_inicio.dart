import 'package:flutter/material.dart';

import '../dominio/banco_preguntas.dart';
import 'duelo_viewmodel.dart';
import 'pantalla_duelo.dart';

class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key, BancoPreguntas? banco, this.preguntasPorPartida = 10})
      : _banco = banco;

  final BancoPreguntas? _banco;
  final int preguntasPorPartida;

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  final _jugador1 = TextEditingController(text: 'Jugador 1');
  final _jugador2 = TextEditingController(text: 'Jugador 2');
  late final BancoPreguntas _banco = widget._banco ?? BancoPreguntas();

  @override
  void dispose() {
    _jugador1.dispose();
    _jugador2.dispose();
    super.dispose();
  }

  void _jugar() {
    final viewModel = DueloViewModel(
      jugador1: _jugador1.text,
      jugador2: _jugador2.text,
      preguntas: _banco.tomar(widget.preguntasPorPartida),
    );
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => PantallaDuelo(viewModel: viewModel)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1B1B2F),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🇲🇽', style: TextStyle(fontSize: 64)),
                const Text(
                  'Quiz Mexicano',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Duelo de cultura mexicana para dos',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 32),
                _CampoNombre(key: const Key('nombre_j1'), controller: _jugador1, etiqueta: 'Jugador 1'),
                const SizedBox(height: 12),
                _CampoNombre(key: const Key('nombre_j2'), controller: _jugador2, etiqueta: 'Jugador 2'),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    key: const Key('jugar'),
                    style: FilledButton.styleFrom(backgroundColor: const Color(0xFF006847)),
                    onPressed: _jugar,
                    child: const Text('Jugar', style: TextStyle(fontSize: 20)),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Pongan el teléfono acostado entre los dos.\n'
                  'Gana el punto el primero que conteste bien.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white54),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CampoNombre extends StatelessWidget {
  const _CampoNombre({super.key, required this.controller, required this.etiqueta});

  final TextEditingController controller;
  final String etiqueta;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: etiqueta,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white10,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
