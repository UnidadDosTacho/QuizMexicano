import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_mexicano/dominio/banco_preguntas.dart';
import 'package:quiz_mexicano/dominio/pregunta.dart';
import 'package:quiz_mexicano/presentacion/duelo_viewmodel.dart';
import 'package:quiz_mexicano/presentacion/pantalla_duelo.dart';
import 'package:quiz_mexicano/presentacion/pantalla_inicio.dart';

List<Pregunta> preguntasDePrueba() => [
      Pregunta(texto: 'Pregunta uno', opciones: ['a', 'b', 'c', 'd'], indiceCorrecto: 1),
      Pregunta(texto: 'Pregunta dos', opciones: ['e', 'f', 'g', 'h'], indiceCorrecto: 2),
    ];

void tamanoTelefono(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

Future<DueloViewModel> abrirDuelo(WidgetTester tester) async {
  tamanoTelefono(tester);
  final vm = DueloViewModel(jugador1: 'Ana', jugador2: 'Beto', preguntas: preguntasDePrueba());
  await tester.pumpWidget(MaterialApp(home: PantallaDuelo(viewModel: vm)));
  return vm;
}

void main() {
  testWidgets('el duelo muestra la pregunta a los dos jugadores', (tester) async {
    await abrirDuelo(tester);
    expect(find.text('Pregunta uno'), findsNWidgets(2));
    expect(find.byKey(const Key('j0_op0')), findsOneWidget);
    expect(find.byKey(const Key('j1_op0')), findsOneWidget);
  });

  testWidgets('acertar suma el punto en el marcador', (tester) async {
    await abrirDuelo(tester);
    await tester.tap(find.byKey(const Key('j0_op1')));
    await tester.pump();
    expect(find.text('Ana  1 - 0  Beto'), findsOneWidget);
    expect(find.text('¡Ganaste el punto!'), findsOneWidget);
    expect(find.byKey(const Key('siguiente')), findsOneWidget);
  });

  testWidgets('al terminar las preguntas se ve el ganador', (tester) async {
    await abrirDuelo(tester);
    await tester.tap(find.byKey(const Key('j1_op1')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('siguiente')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('j1_op2')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('siguiente')));
    await tester.pump();
    expect(find.text('¡Ganó Beto!'), findsOneWidget);
  });

  testWidgets('desde el inicio el botón Jugar abre el duelo', (tester) async {
    tamanoTelefono(tester);
    await tester.pumpWidget(MaterialApp(
      home: PantallaInicio(banco: BancoPreguntas(preguntasDePrueba()), preguntasPorPartida: 2),
    ));
    await tester.enterText(find.byKey(const Key('nombre_j1')), 'Luis');
    await tester.tap(find.byKey(const Key('jugar')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Luis  0 - 0'), findsOneWidget);
  });
}
