defmodule PlugExempleTest.RouterTest do
  use ExUnit.Case
  use Plug.Test

  alias PlugExemple.Router

  @content "<html><body>Hi!</body></html>"
  @mimetype "text/html"

  @opts Router.init([])

  test "returns welcome" do
    conn =
      :get
      |> conn("/", "")
      |> Router.call(@opts)

    assert conn.state == :sent
    assert conn.status == 200
  end

  test "returns uploaded" do
    request =
      :get
      |> conn("/upload?content=#{@content}&mimetype=#{@mimetype}")
      |> Router.call(@opts)

    assert request.state == :sent
    assert request.status == 201
  end

  test "returns 404" do
    request =
      :get
      |> conn("/missing/route", "")
      |> Router.call(@opts)

    assert request.state == :sent
    assert request.status == 404
  end
end
