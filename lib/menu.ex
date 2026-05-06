defmodule Menu do
  @moduledoc """
  Interfaz por consola para el sistema de gestión del gimnasio.
  """

  @doc """
  Inicia el menú interactivo.
  """
  def iniciar do
    # Cargar datos al iniciar
    case Gimnasio.cargar_datos() do
      {:ok, socios} ->
        loop(socios)

      {:error, error} ->
        IO.puts("Error al cargar datos: #{error}")
        IO.puts("Se iniciará con lista vacía.")
        loop(%{})
    end
  end

  defp loop(socios) do
    mostrar_menu()
    opcion = IO.gets("> ") |> String.trim() |> String.to_integer()

    case opcion do
      1 -> crear_socio(socios)
      2 -> eliminar_socio(socios)
      3 -> inscribir_clase(socios)
      4 -> desinscribir_clase(socios)
      5 -> buscar_socio(socios)
      6 -> listar_socios(socios)
      7 -> listar_por_clase(socios)
      8 -> listar_clases_socio(socios)
      0 -> salir()
      _ -> opcion_invalida(socios)
    end
  end

  defp mostrar_menu do
    IO.puts("""
    \n===== SISTEMA DE GIMNASIO =====
    1. Crear socio
    2. Eliminar socio
    3. Inscribir socio en clase
    4. Desinscribir socio de clase
    5. Buscar socio por cédula
    6. Listar todos los socios
    7. Listar socios por clase
    8. Listar clases de un socio
    0. Salir
    """)
  end

  defp crear_socio(socios) do
    IO.puts("\n--- CREAR SOCIO ---")
    cedula = pedir_string("Cédula: ")
    nombre = pedir_string("Nombre: ")
    edad = pedir_entero("Edad: ")
    clases = pedir_lista_clases()

    case Gimnasio.crear_socio(socios, cedula, nombre, edad, clases) do
      {:ok, nuevos_socios} ->
        IO.puts("✅ Socio creado exitosamente.")
        loop(nuevos_socios)

      {:error, motivo} ->
        IO.puts("❌ Error: #{motivo}")
        loop(socios)
    end
  end

  defp eliminar_socio(socios) do
    IO.puts("\n--- ELIMINAR SOCIO ---")
    cedula = pedir_string("Cédula del socio a eliminar: ")

    case Gimnasio.eliminar_socio(socios, cedula) do
      {:ok, nuevos_socios} ->
        IO.puts("✅ Socio eliminado.")
        loop(nuevos_socios)

      {:error, motivo} ->
        IO.puts("❌ Error: #{motivo}")
        loop(socios)
    end
  end

  defp inscribir_clase(socios) do
    IO.puts("\n--- INSCRIBIR EN CLASE ---")
    cedula = pedir_string("Cédula del socio: ")
    clase = pedir_string("Nombre de la clase: ")

    case Gimnasio.inscribir_clase(socios, cedula, clase) do
      {:ok, nuevos_socios} ->
        IO.puts("✅ Inscripción exitosa.")
        loop(nuevos_socios)

      {:error, motivo} ->
        IO.puts("❌ Error: #{motivo}")
        loop(socios)
    end
  end

  defp desinscribir_clase(socios) do
    IO.puts("\n--- DESINSCRIBIR DE CLASE ---")
    cedula = pedir_string("Cédula del socio: ")
    clase = pedir_string("Nombre de la clase: ")

    case Gimnasio.desinscribir_clase(socios, cedula, clase) do
      {:ok, nuevos_socios} ->
        IO.puts("✅ Desinscripción exitosa.")
        loop(nuevos_socios)

      {:error, motivo} ->
        IO.puts("❌ Error: #{motivo}")
        loop(socios)
    end
  end

  defp buscar_socio(socios) do
    IO.puts("\n--- BUSCAR SOCIO ---")
    cedula = pedir_string("Cédula: ")

    case Gimnasio.buscar_socio(socios, cedula) do
      {:ok, socio} ->
        IO.puts("✅ Socio encontrado:")
        IO.puts("  Cédula: #{socio.cedula}")
        IO.puts("  Nombre: #{socio.nombre}")
        IO.puts("  Edad: #{socio.edad}")
        IO.puts("  Clases: #{Enum.join(socio.clases, ", ")}")
        loop(socios)

      {:error, motivo} ->
        IO.puts("❌ Error: #{motivo}")
        loop(socios)
    end
  end

  defp listar_socios(socios) do
    IO.puts("\n--- LISTA DE SOCIOS ---")

    case Gimnasio.listar_socios(socios) do
      {:ok, []} ->
        IO.puts("No hay socios registrados.")

      {:ok, lista} ->
        Enum.each(lista, fn socio ->
          IO.puts("Cédula: #{socio.cedula} - #{socio.nombre} (Edad: #{socio.edad})")
          IO.puts("  Clases: #{Enum.join(socio.clases, ", ")}")
          IO.puts("")
        end)
    end

    loop(socios)
  end

  defp listar_por_clase(socios) do
    IO.puts("\n--- SOCIOS POR CLASE ---")
    clase = pedir_string("Nombre de la clase: ")

    case Gimnasio.listar_por_clase(socios, clase) do
      {:ok, []} ->
        IO.puts("No hay socios inscritos en '#{clase}'.")

      {:ok, lista} ->
        IO.puts("Socios inscritos en '#{clase}':")

        Enum.each(lista, fn socio ->
          IO.puts("  #{socio.nombre} (Cédula: #{socio.cedula})")
        end)
    end

    loop(socios)
  end

  defp listar_clases_socio(socios) do
    IO.puts("\n--- CLASES DE UN SOCIO ---")
    cedula = pedir_string("Cédula del socio: ")

    case Gimnasio.listar_clases_socio(socios, cedula) do
      {:ok, clases} ->
        IO.puts("Clases: #{Enum.join(clases, ", ")}")

      {:error, motivo} ->
        IO.puts("❌ Error: #{motivo}")
    end

    loop(socios)
  end

  # Funciones auxiliares de entrada
  defp pedir_string(mensaje) do
    IO.gets(mensaje) |> String.trim()
  end

  defp pedir_entero(mensaje) do
    IO.gets(mensaje) |> String.trim() |> String.to_integer()
  end

  defp pedir_lista_clases do
    IO.gets("Clases (separadas por coma, ej: Yoga,Pilates): ")
    |> String.trim()
    |> String.split(",", trim: true)
    |> Enum.map(&String.trim/1)
  end

  defp opcion_invalida(socios) do
    IO.puts("❌ Opción inválida. Por favor ingrese un número entre 0 y 8.")
    loop(socios)
  end

  defp salir do
    IO.puts("¡Hasta luego!")
    System.halt()
  end
end
