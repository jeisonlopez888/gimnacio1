defmodule GestionArchivos do
  @moduledoc """
  Lectura y escritura del archivo CSV de socios.
  Las clases múltiples se guardan en una sola celda separadas por `;` para no romper el CSV.
  """

  @default_archivo "socios.csv"

  defp ruta do
    Application.get_env(:gimnasio, :archivo_socios, @default_archivo)
  end

  @doc """
  Lee el CSV y retorna `{:ok, mapa_cedula_a_socio}` o `{:error, motivo}`.
  Si el archivo no existe, retorna mapa vacío.
  """
  def leer do
    path = ruta()

    case File.read(path) do
      {:ok, bin} ->
        contenido = String.trim_leading(bin, "\uFEFF")
        parsear(contenido)

      {:error, :enoent} ->
        {:ok, %{}}

      {:error, reason} ->
        {:error, "No se pudo leer #{path}: #{:file.format_error(reason)}"}
    end
  end

  defp parsear(contenido) do
    lineas =
      contenido
      |> String.split(~r/\r?\n/, trim: true)
      |> Enum.reject(&(&1 == ""))

    case lineas do
      [] ->
        {:ok, %{}}

      [cabecera | filas] ->
        if cabecera_valida?(cabecera) do
          construir_mapa(filas)
        else
          {:error, "Formato CSV inválido: se esperaba cabecera cedula,nombre,edad,clases"}
        end
    end
  end

  defp cabecera_valida?(linea) do
    linea |> String.trim() |> String.downcase() == "cedula,nombre,edad,clases"
  end

  defp construir_mapa(filas) do
    Enum.reduce_while(filas, {:ok, %{}}, fn fila, {:ok, acc} ->
      case fila_a_socio(fila) do
        {:ok, {cedula, socio}} -> {:cont, {:ok, Map.put(acc, cedula, socio)}}
        {:error, _} = err -> {:halt, err}
      end
    end)
  end

  defp fila_a_socio(fila) do
    case String.split(fila, ",", parts: 4) do
      [ced, nom, edad_str, clases_str] ->
        ced = String.trim(ced)
        nom = String.trim(nom)
        edad_str = String.trim(edad_str)
        clases_str = String.trim(clases_str)

        case Integer.parse(edad_str) do
          {edad, ""} ->
            clases =
              if clases_str == "" do
                []
              else
                clases_str |> String.split(";", trim: true) |> Enum.map(&String.trim/1)
              end

            case Socio.crear(ced, nom, edad, clases) do
              {:ok, socio} -> {:ok, {ced, socio}}
              {:error, msg} -> {:error, "Fila inválida (#{fila}): #{msg}"}
            end

          _ ->
            {:error, "Edad inválida en fila: #{fila}"}
        end

      _ ->
        {:error, "Fila con formato incorrecto: #{fila}"}
    end
  end

  @doc """
  Escribe el mapa de socios al CSV. Retorna `:ok` o `{:error, motivo}`.
  """
  def escribir(socios_map) when is_map(socios_map) do
    path = ruta()

    lineas =
      socios_map
      |> Map.values()
      |> Enum.sort_by(& &1.cedula)
      |> Enum.map(fn s ->
        clases = Enum.join(s.clases, ";")
        "#{s.cedula},#{s.nombre},#{s.edad},#{clases}"
      end)

    contenido =
      (["cedula,nombre,edad,clases"] ++ lineas)
      |> Enum.join("\n")
      |> Kernel.<>("\n")

    case File.write(path, contenido) do
      :ok -> :ok
      {:error, reason} -> {:error, "No se pudo escribir #{path}: #{:file.format_error(reason)}"}
    end
  end
end
