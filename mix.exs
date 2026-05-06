defmodule Gimnasio.MixProject do
  use Mix.Project

  def project do
    [
      app: :gimnasio,
      version: "0.1.0",
      elixir: "~> 1.14",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      aliases: aliases()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {Gimnasio.Application, []}
    ]
  end

  defp deps do
    []
  end

  defp aliases do
    [
      menu: ["run", "-e", "Menu.iniciar()"]
    ]
  end
end
