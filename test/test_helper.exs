ExUnit.start()

tmp =
  Path.join(System.tmp_dir!(), "gimnasio_test_socios_#{:erlang.unique_integer([:positive])}.csv")

File.write!(tmp, "cedula,nombre,edad,clases\n")
Application.put_env(:gimnasio, :archivo_socios, tmp)
