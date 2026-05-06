defmodule Socio do
  @moduledoc """
  Define la estructura de un socio del gimnasio y sus validaciones.
  """

  defstruct [:cedula, :nombre, :edad, :clases]

  @type t :: %__MODULE__{
          cedula: String.t(),
          nombre: String.t(),
          edad: non_neg_integer(),
          clases: list(String.t())
        }

  @doc """
  Crea un nuevo socio con validaciones.
  Retorna {:ok, %Socio{}} o {:error, razon}
  """
  def crear(cedula, nombre, edad, clases) when is_list(clases) do
    %__MODULE__{
      cedula: cedula,
      nombre: nombre,
      edad: edad,
      clases: clases
    }
    |> validar()
  end

  @doc """
  Valida que los campos del socio sean correctos.
  Retorna {:ok, socio} o {:error, razon}
  """
  def validar(%__MODULE__{cedula: cedula, nombre: nombre, edad: edad} = socio) do
    cond do
      String.trim(cedula) == "" ->
        {:error, "La cédula no puede estar vacía"}

      String.trim(nombre) == "" ->
        {:error, "El nombre no puede estar vacío"}

      not is_integer(edad) or edad <= 0 ->
        {:error, "La edad debe ser un número entero positivo"}

      true ->
        {:ok, socio}
    end
  end

  # Cláusula por si se pasa algo que no es struct
  def validar(_), do: {:error, "Datos inválidos para socio"}
end
