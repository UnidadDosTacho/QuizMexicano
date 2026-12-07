# Corre cada ciclo TDD (rojo y verde) y toma una captura real de la pantalla.
# Uso, desde la terminal de VS Code dentro de quiz_mexicano:
#   powershell -ExecutionPolicy Bypass -File .\tomar_capturas.ps1

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type @"
using System.Runtime.InteropServices;
public class Dpi { [DllImport("user32.dll")] public static extern bool SetProcessDPIAware(); }
"@
[Dpi]::SetProcessDPIAware() | Out-Null

$carpeta = Join-Path $PSScriptRoot 'images\tdd'
New-Item -ItemType Directory -Force -Path $carpeta | Out-Null

function Capturar($nombre) {
    Start-Sleep -Milliseconds 1500
    $b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
    $bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.CopyFromScreen($b.Location, [System.Drawing.Point]::Empty, $b.Size)
    $ruta = Join-Path $carpeta $nombre
    $bmp.Save($ruta, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bmp.Dispose()
    Write-Host "  captura guardada: images\tdd\$nombre" -ForegroundColor DarkGray
}

function Correr($prueba) {
    Clear-Host
    Write-Host "PS $PWD> git config --global user.name; flutter test $prueba" -ForegroundColor Gray
    git config --global user.name
    flutter test $prueba
}

$ciclos = @(
    @{ n = '01'; nombre = 'pregunta';  codigo = 'lib\dominio\pregunta.dart';               prueba = 'test/pregunta_test.dart' },
    @{ n = '02'; nombre = 'banco';     codigo = 'lib\dominio\banco_preguntas.dart';        prueba = 'test/banco_preguntas_test.dart' },
    @{ n = '03'; nombre = 'ronda';     codigo = 'lib\dominio\ronda.dart';                  prueba = 'test/ronda_test.dart' },
    @{ n = '04'; nombre = 'marcador';  codigo = 'lib\dominio\marcador.dart';               prueba = 'test/marcador_test.dart' },
    @{ n = '05'; nombre = 'viewmodel'; codigo = 'lib\presentacion\duelo_viewmodel.dart';   prueba = 'test/duelo_viewmodel_test.dart' },
    @{ n = '06'; nombre = 'pantallas'; codigo = 'lib\presentacion\pantalla_duelo.dart';    prueba = 'test/widget_test.dart' }
)

flutter pub get | Out-Null

foreach ($c in $ciclos) {
    # Abre la prueba en el editor para que salga en la captura
    code -r $c.prueba
    Start-Sleep -Seconds 2

    # FASE ROJA: se esconde el código y la prueba falla
    $archivo = Split-Path $c.codigo -Leaf
    Rename-Item -Path $c.codigo -NewName "$archivo.bak"
    if (Test-Path $c.codigo) {
        Write-Host "No se pudo esconder $($c.codigo). Ciérralo en VS Code y vuelve a correr el script." -ForegroundColor Red
        exit 1
    }
    try {
        Correr $c.prueba
        Capturar "$($c.n)-$($c.nombre)-roja.png"
    }
    finally {
        # Siempre se regresa el código, aunque algo falle
        Rename-Item -Path "$($c.codigo).bak" -NewName $archivo
    }

    # FASE VERDE: con el código, la prueba pasa
    Correr $c.prueba
    Capturar "$($c.n)-$($c.nombre)-verde.png"
}

# EJECUCIÓN COMPLETA
code -r test/widget_test.dart
Start-Sleep -Seconds 2
Clear-Host
Write-Host "PS $PWD> git config --global user.name; flutter test" -ForegroundColor Gray
git config --global user.name
flutter test
Capturar '07-app-34-pruebas.png'

Write-Host ''
Write-Host 'Listo. Revisa la carpeta images\tdd' -ForegroundColor Green
Write-Host 'Falta solo app-final.png: una captura de la app en tu teléfono.' -ForegroundColor Yellow
