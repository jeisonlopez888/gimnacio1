defmodule Gimnasio.Application do
  @moduledoc false
  use Application

  def start(_type, _args) do
    # No iniciamos el menú automáticamente para evitar errores de E/S
    # El usuario deberá ejecutar Menu.iniciar() dentro de IEx
    children = []
    opts = [strategy: :one_for_one, name: Gimnasio.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
