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

## Requisitos

- [Elixir](https://elixir-lang.org/install.html) 1.14 o superior y Erlang/OTP compatibles.

## Ejecución

1. Clonar el repositorio (o copiar la carpeta del proyecto).
2. En la raíz del proyecto: `mix deps.get` (no hay dependencias externas; actualiza el entorno Mix).
3. Iniciar el menú interactivo con cualquiera de estas opciones:
   - `mix menu` (alias definido en `mix.exs`)
   - `mix run -e "Menu.iniciar()"`
   - `iex -S mix` y luego `Menu.iniciar()`

Los datos se leen y escriben en `socios.csv` en la raíz del proyecto (configurable con `config :gimnasio, :archivo_socios` en `config/config.exs`).

## Pruebas

```bash
mix test
```

Las pruebas usan un CSV temporal y no modifican tu `socios.csv`.

## Estructura del proyecto

- `lib/socio.ex` – Definición del struct `Socio` y validaciones.
- `lib/gestion_archivos.ex` – Lectura y escritura del archivo `socios.csv`.
- `lib/gimnasio.ex` – Lógica de negocio (mapa de socios, operaciones).
- `lib/menu.ex` – Interfaz por consola.
- `lib/gimnasio/application.ex` – Configuración para arranque automático.
- `test/gimnasio_test.exs` – Pruebas unitarias.