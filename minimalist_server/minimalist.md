# roteiro

- Se apresentar
- vamos falar de:
  - libs http (cowbow, plug)
  - Iniciar projeto mix
  - Falar da estrura mix
  - Estrutura application.ex
  - Falar do Supervisor e o modelo de concorrencia do erlang
  - Estrutura PlugExemple.HelloWorldPlug
  - Estrutura de rotas
  - Iniciar um projeto pheonix

# iniciar projeto

referencias:
https://elixirschool.com/en/lessons/misc/plug

```bash
mix new minimal_server --sup
```

```bash
cd minimal_server
```

# PlugCowboy

```elixir
def deps do
  [
    {:plug_cowboy, "~> 2.0"},
  ]
end
```

```bash
mix deps.get
```

# Hello Workd

```elixir
# lib/minimal_server/hello_world_plug.ex
defmodule MinimalSever.MinimalServerPlug do
  import Plug.Conn

  def init(options), do: options

  def call(conn, _opts) do
    conn
    |> put_resp_content_type("text/plain")
    |> send_resp(200, "Hello World!\n")
  end
end
```

# Configuring

```elixir
# lib/minimal_server/application.ex
defmodule MinimalSever.Application do
  use Application
  require Logger

  def start(_type, _args) do
    children = [
      {Plug.Cowboy, scheme: :http, plug: MinimalSever.HelloWorldPlug, options: [port: 8080]}
    ]
    opts = [strategy: :one_for_one, name: MinimalSever.Supervisor]

    Logger.info("Starting application...")

    Supervisor.start_link(children, opts)
  end
end
```

# mix config

```elixir
# mix.exs
def application do
  [
    extra_applications: [:logger],
    mod: {MinimalSever.Application, []}
  ]
end
```

```bash
mix run --no-halt
```

# Roteamento

```elixir
# lib/minimal_server/router.ex
defmodule MinimalSever.Router do
  use Plug.Router

  plug :match
  plug :dispatch

  get "/" do
    send_resp(conn, 200, "Welcome")
  end

  match _ do
    send_resp(conn, 404, "Oops!")
  end
end
```

#

```elixir
# lib/example/application.ex
def start(_type, _args) do
  children = [
    {Plug.Cowboy, scheme: :http, plug: Example.Router, options: [port: 8080]}
  ]
  opts = [strategy: :one_for_one, name: Example.Supervisor]

  Logger.info("Starting application...")

  Supervisor.start_link(children, opts)
end

```

# cUrl

```

```
