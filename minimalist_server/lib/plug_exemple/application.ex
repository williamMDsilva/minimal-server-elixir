defmodule PlugExemple.Application do
  require Logger
  require PlugExemple.Router
  use Application

  @impl true
  def start(_type, _args) do
    # TODO redefectory to use PlugExemple.Router
    children = [
      {Plug.Cowboy, scheme: :http, plug: PlugExemple.HelloWorldPlug, options: [port: cowboy_port()]}
    ]

    Logger.info("Starting application...")

    opts = [strategy: :one_for_one, name: PlugExemple.Supervisor]

    Supervisor.start_link(children, opts)
  end

  defp cowboy_port do
    # Application.get_env(:plug_exemple, :cowboy_port)
    Application.get_env(:plug_exemple, :cowboy_port_v2)
  end
end
