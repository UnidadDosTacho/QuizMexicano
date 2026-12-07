# Quiz Mexicano - duelo de cultura en un solo teléfono

Juego de preguntas de cultura mexicana para dos jugadores en el mismo teléfono. La pantalla se divide en dos: el jugador 2 ve su mitad volteada desde el otro lado de la mesa. Los dos reciben la misma pregunta al mismo tiempo y gana el punto el primero que contesta bien. Quien se equivoca queda bloqueado en esa pregunta. Después de 10 preguntas se muestra el ganador. La app no usa internet ni APIs: las preguntas vienen dentro del código.

**Autor:** Luis Fernando Campuzano H.

## Desarrollo con TDD

Cada ciclo empieza con una prueba que falla (fase roja) y termina con el código mínimo que la hace pasar (fase verde). El proyecto sigue una Arquitectura Limpia sencilla: `dominio/` tiene las reglas del juego en Dart puro y `presentacion/` tiene el ViewModel y las pantallas.

### Ciclo 1 - La pregunta

Una pregunta tiene un texto, exactamente 4 opciones y el índice de la correcta. Las pruebas verifican que reconoce la respuesta correcta, que rechaza las incorrectas y que no permite crear preguntas mal formadas.

**Fase roja**

![Pregunta en rojo](docs/images/tdd/01-pregunta-roja.png)

**Fase verde**

![Pregunta en verde](docs/images/tdd/01-pregunta-verde.png)

### Ciclo 2 - Banco de preguntas

El banco guarda 20 preguntas de historia, geografía, comida, tradiciones y cultura, entre ellas varias de Dolores Hidalgo. Para cada partida toma 10 al azar sin repetir. Las pruebas usan una semilla fija para que el orden sea siempre el mismo.

**Fase roja**

![Banco en rojo](docs/images/tdd/02-banco-roja.png)

**Fase verde**

![Banco en verde](docs/images/tdd/02-banco-verde.png)

### Ciclo 3 - La ronda: gana el más rápido

Es la regla principal del juego: el primero que acierta gana la ronda, el que falla queda bloqueado y el otro todavía puede contestar. Si los dos fallan, la ronda termina sin ganador.

**Fase roja**

![Ronda en rojo](docs/images/tdd/03-ronda-roja.png)

**Fase verde**

![Ronda en verde](docs/images/tdd/03-ronda-verde.png)

### Ciclo 4 - Marcador y ganador

El marcador suma los puntos de cada jugador, decide quién ganó y reconoce el empate. Si un nombre viene vacío, usa "Jugador 1" o "Jugador 2".

**Fase roja**

![Marcador en rojo](docs/images/tdd/04-marcador-roja.png)

**Fase verde**

![Marcador en verde](docs/images/tdd/04-marcador-verde.png)

### Ciclo 5 - ViewModel del duelo

El `DueloViewModel` une la ronda y el marcador. Suma el punto cuando hay un acierto, avisa a la vista, solo deja pasar a la siguiente pregunta cuando la ronda terminó y marca la partida como terminada después de la última pregunta.

**Fase roja**

![ViewModel en rojo](docs/images/tdd/05-viewmodel-roja.png)

**Fase verde**

![ViewModel en verde](docs/images/tdd/05-viewmodel-verde.png)

### Ciclo 6 - Pantallas

Las pruebas de widgets abren la pantalla del duelo en tamaño de teléfono, tocan los botones de cada jugador y verifican que el marcador cambia, que aparece el botón **Siguiente** y que al final se muestra el ganador. También prueban que el botón **Jugar** de la pantalla de inicio abre el duelo.

**Fase roja**

![Pantallas en rojo](docs/images/tdd/06-pantallas-roja.png)

**Fase verde**

![Pantallas en verde](docs/images/tdd/06-pantallas-verde.png)

## Ejecución completa

`flutter test` corre las 34 pruebas del proyecto.

![34 pruebas aprobadas](docs/images/tdd/07-pruebas-completas.png)

## Ejecutar localmente

```powershell
cd C:\Users\LuisF\Unidad2Tacho\QuizMexicano\quiz_mexicano
flutter pub get
flutter analyze
flutter test
flutter run
```

Para jugar, escriban sus nombres, toquen **Jugar** y pongan el teléfono acostado entre los dos. Cuando alguien gane la pregunta, toquen **Siguiente**.

## Aplicación terminada

<p align="center">
  <img src="docs/images/tdd/app-final.png" alt="Quiz Mexicano ejecutándose en Android" width="360">
</p>
