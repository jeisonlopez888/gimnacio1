defmodule Gimnasio.Application do
  @moduledoc false
  use Application

  def start(_type, _args) do
    # Iniciar el menú en un proceso separado para no bloquear el supervisor
    # En este caso, simplemente ejecutamos Menu.iniciar/0 en el proceso principal.
    # Para aplicaciones OTP, deberíamos iniciar un supervisor, pero para este taller es suficiente.
    Menu.iniciar()
    # El menú es un bucle infinito; nunca retorna. No necesitamos un supervisor.
    {:ok, self()}
  end
end
