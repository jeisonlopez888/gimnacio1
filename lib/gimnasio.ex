defmodule Gimnasio do
  @moduledoc """
  Lógica de negocio del gimnasio.
  Mantiene un mapa de socios: %{"cedula" => %Socio{...}}
  Todas las operaciones que modifican datos persisten automáticamente.
  """

  @doc """
  Carga los datos desde el archivo CSV.
  Retorna {:ok, mapa_de_socios} o {:error, razon}
  """
  def cargar_datos do
    case GestionArchivos.leer() do
      {:ok, socios} -> {:ok, socios}
      error -> error
    end
  end

  @doc """
  Guarda el mapa de socios en el archivo CSV.
  Retorna :ok o {:error, razon}
  """
  def guardar_datos(socios_map) do
    GestionArchivos.escribir(socios_map)
  end

  @doc """
  Crea un nuevo socio.
  Retorna {:ok, nuevo_mapa} o {:error, motivo}
  """
  def crear_socio(socios_map, cedula, nombre, edad, clases) do
    with nil <- Map.get(socios_map, cedula),
         {:ok, socio} <- Socio.crear(cedula, nombre, edad, clases),
         true <- Enum.uniq(clases) == clases do
      nuevo_mapa = Map.put(socios_map, cedula, socio)

      case guardar_datos(nuevo_mapa) do
        :ok -> {:ok, nuevo_mapa}
        error -> error
      end
    else
      %Socio{} -> {:error, "La cédula #{cedula} ya existe"}
      false -> {:error, "La lista de clases contiene elementos duplicados"}
      {:error, motivo} -> {:error, motivo}
      _ -> {:error, "Error desconocido al crear socio"}
    end
  end

  @doc """
  Elimina un socio por cédula.
  Retorna {:ok, nuevo_mapa} o {:error, motivo}
  """
  def eliminar_socio(socios_map, cedula) do
    case Map.get(socios_map, cedula) do
      nil ->
        {:error, "No existe socio con cédula #{cedula}"}

      _socio ->
        nuevo_mapa = Map.delete(socios_map, cedula)

        case guardar_datos(nuevo_mapa) do
          :ok -> {:ok, nuevo_mapa}
          error -> error
        end
    end
  end

  @doc """
  Inscribe a un socio en una clase (si no está ya inscrito).
  Retorna {:ok, nuevo_mapa} o {:error, motivo}
  """
  def inscribir_clase(socios_map, cedula, clase) do
    case Map.get(socios_map, cedula) do
      nil ->
        {:error, "No existe socio con cédula #{cedula}"}

      socio ->
        if clase in socio.clases do
          {:error, "El socio ya está inscrito en #{clase}"}
        else
          nuevas_clases = socio.clases ++ [clase]
          socio_actualizado = %{socio | clases: nuevas_clases}
          nuevo_mapa = Map.put(socios_map, cedula, socio_actualizado)

          case guardar_datos(nuevo_mapa) do
            :ok -> {:ok, nuevo_mapa}
            error -> error
          end
        end
    end
  end

  @doc """
  Desinscribe a un socio de una clase.
  Retorna {:ok, nuevo_mapa} o {:error, motivo}
  """
  def desinscribir_clase(socios_map, cedula, clase) do
    case Map.get(socios_map, cedula) do
      nil ->
        {:error, "No existe socio con cédula #{cedula}"}

      socio ->
        if clase not in socio.clases do
          {:error, "El socio no está inscrito en #{clase}"}
        else
          nuevas_clases = Enum.filter(socio.clases, fn c -> c != clase end)
          socio_actualizado = %{socio | clases: nuevas_clases}
          nuevo_mapa = Map.put(socios_map, cedula, socio_actualizado)

          case guardar_datos(nuevo_mapa) do
            :ok -> {:ok, nuevo_mapa}
            error -> error
          end
        end
    end
  end

  @doc """
  Busca un socio por cédula.
  Retorna {:ok, socio} o {:error, motivo}
  """
  def buscar_socio(socios_map, cedula) do
    case Map.get(socios_map, cedula) do
      nil -> {:error, "No existe socio con cédula #{cedula}"}
      socio -> {:ok, socio}
    end
  end

  @doc """
  Lista todos los socios (retorna la lista de structs).
  """
  def listar_socios(socios_map) do
    socios = Map.values(socios_map)
    {:ok, socios}
  end

  @doc """
  Lista todas las clases de un socio dada su cédula.
  Retorna {:ok, lista_de_clases} o {:error, motivo}
  """
  def listar_clases_socio(socios_map, cedula) do
    case Map.get(socios_map, cedula) do
      nil -> {:error, "No existe socio con cédula #{cedula}"}
      socio -> {:ok, socio.clases}
    end
  end

  @doc """
  Lista todos los socios inscritos en una clase específica.
  Retorna {:ok, lista_de_socios} (puede ser vacía).
  """
  def listar_por_clase(socios_map, nombre_clase) do
    socios =
      socios_map
      |> Map.values()
      |> Enum.filter(fn socio -> nombre_clase in socio.clases end)

    {:ok, socios}
  end
end
