# Pasos para construir Quiz Mexicano con TDD

Sigue estos pasos en VS Code. En cada ciclo tomas dos capturas: una en rojo y otra en verde. Guárdalas en `docs/images/tdd/` con el nombre indicado y el README las mostrará solas.

## 0. Crear el proyecto

```powershell
mkdir C:\Users\LuisF\Unidad2Tacho\QuizMexicano
cd C:\Users\LuisF\Unidad2Tacho\QuizMexicano
flutter create --platforms android quiz_mexicano
cd quiz_mexicano
code .
```

1. Borra `test/widget_test.dart`, el que trae Flutter por defecto.
2. Reemplaza `pubspec.yaml` y `analysis_options.yaml` con los de este zip.
3. Crea las carpetas `lib/dominio`, `lib/presentacion` y `docs/images/tdd`.
4. Corre `flutter pub get`.

## Ciclos

En cada ciclo:
1. **Roja:** copia solo el archivo de prueba, ábrelo y corre el comando. Va a fallar porque el código todavía no existe. Toma la captura con la prueba abierta y la terminal visible.
2. **Verde:** copia el archivo o los archivos de `lib`, corre el mismo comando y toma la captura cuando diga `All tests passed!`.

| Ciclo | Prueba (roja) | Código (verde) | Comando | Capturas |
|---|---|---|---|---|
| 1 | `test/pregunta_test.dart` | `lib/dominio/pregunta.dart` | `flutter test test/pregunta_test.dart` | `01-pregunta-roja.png`, `01-pregunta-verde.png` |
| 2 | `test/banco_preguntas_test.dart` | `lib/dominio/banco_preguntas.dart` | `flutter test test/banco_preguntas_test.dart` | `02-banco-roja.png`, `02-banco-verde.png` |
| 3 | `test/ronda_test.dart` | `lib/dominio/ronda.dart` | `flutter test test/ronda_test.dart` | `03-ronda-roja.png`, `03-ronda-verde.png` |
| 4 | `test/marcador_test.dart` | `lib/dominio/marcador.dart` | `flutter test test/marcador_test.dart` | `04-marcador-roja.png`, `04-marcador-verde.png` |
| 5 | `test/duelo_viewmodel_test.dart` | `lib/presentacion/duelo_viewmodel.dart` | `flutter test test/duelo_viewmodel_test.dart` | `05-viewmodel-roja.png`, `05-viewmodel-verde.png` |
| 6 | `test/widget_test.dart` | `lib/presentacion/pantalla_duelo.dart`, `pantalla_resultado.dart`, `pantalla_inicio.dart` y `lib/main.dart` | `flutter test test/widget_test.dart` | `06-pantallas-roja.png`, `06-pantallas-verde.png` |

## Al final

1. Corre `flutter test` y toma la captura donde diga `+34: All tests passed!`. Guárdala como `07-pruebas-completas.png`.
2. Corre `flutter run` en tu teléfono y toma una captura del juego, de preferencia a media partida. Pásala a la compu como `app-final.png`.
3. Sube todo a GitHub:

```powershell
git init -b main
git add .
git commit -m "Quiz Mexicano con TDD"
git remote add origin git@github.com:UnidadDosTacho/QuizMexicano.git
git push -u origin main
```

Cambia la URL del `remote` si tu repositorio tiene otro nombre.
