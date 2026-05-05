defmodule GimnasioTest do
  use ExUnit.Case
  alias Gimnasio, as: G
  alias Socio

  setup do
    # Crear un mapa inicial con dos socios de prueba
    {:ok, socio1} = Socio.crear("1", "Juan", 30, [])
    {:ok, socio2} = Socio.crear("2", "Ana", 25, ["Yoga"])
    socios = %{socio1.cedula => socio1, socio2.cedula => socio2}
    {:ok, socios: socios}
  end

  test "crear_socio agrega un nuevo socio válido", %{socios: socios} do
    assert {:ok, nuevos} = G.crear_socio(socios, "3", "Luis", 28, ["Natación"])
    assert Map.has_key?(nuevos, "3")
    socio = Map.get(nuevos, "3")
    assert socio.nombre == "Luis"
    assert socio.edad == 28
    assert socio.clases == ["Natación"]
  end

  test "crear_socio rechaza cédula duplicada", %{socios: socios} do
    assert {:error, "La cédula 1 ya existe"} = G.crear_socio(socios, "1", "Pedro", 40, [])
  end

  test "inscribir_clase agrega clase si no existe", %{socios: socios} do
    assert {:ok, nuevos} = G.inscribir_clase(socios, "2", "Pilates")
    socio = Map.get(nuevos, "2")
    assert "Pilates" in socio.clases
  end

  test "inscribir_clase rechaza clase ya existente", %{socios: socios} do
    assert {:error, "El socio ya está inscrito en Yoga"} = G.inscribir_clase(socios, "2", "Yoga")
  end

  test "eliminar_socio remueve socio existente", %{socios: socios} do
    assert {:ok, nuevos} = G.eliminar_socio(socios, "1")
    refute Map.has_key?(nuevos, "1")
    assert Map.has_key?(nuevos, "2")
  end
end
