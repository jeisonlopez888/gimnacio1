# Sistema de Gestión de Gimnasio

## Descripción

Aplicación en Elixir para gestionar socios de un gimnasio, incluyendo creación, eliminación, inscripción a clases, persistencia en CSV y menú interactivo.

## Aprendizajes

- Uso de structs y mapas en Elixir.
- Manejo de archivos CSV (lectura/escritura) con funciones del módulo `File`.
- Implementación de un menú interactivo por consola.
- Persistencia automática después de cada operación.
- Manejo de errores mediante tuplas `{:ok, ...}` y `{:error, ...}`.
- Pruebas unitarias con ExUnit.

## Uso de IA

Durante el desarrollo se utilizó inteligencia artificial (asistente GitHub Copilot / ChatGPT) para:
- Generar la estructura inicial de los módulos.
- Depurar errores de sintaxis y lógica.
- Sugerir mejoras en el manejo de archivos y validaciones.
- Redactar pruebas unitarias.

## Ejecución

1. Clonar el repositorio.
2. Asegurarse de tener Elixir instalado.
3. Ejecutar `mix deps.get` (si hay dependencias, aunque en este caso no se usó NimbleCSV finalmente).
4. Ejecutar `mix run` para iniciar el menú interactivo.
5. También se puede ejecutar `iex -S mix` y llamar a `Menu.iniciar()`.

## Estructura del proyecto

- `lib/socio.ex` – Definición del struct `Socio` y validaciones.
- `lib/gestion_archivos.ex` – Lectura y escritura del archivo `socios.csv`.
- `lib/gimnasio.ex` – Lógica de negocio (mapa de socios, operaciones).
- `lib/menu.ex` – Interfaz por consola.
- `lib/gimnasio/application.ex` – Configuración para arranque automático.
- `test/gimnasio_test.exs` – Pruebas unitarias.
:)