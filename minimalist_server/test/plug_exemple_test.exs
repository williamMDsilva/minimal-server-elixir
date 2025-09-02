defmodule PlugExempleTest do
  use ExUnit.Case
  doctest PlugExemple

  test "greets the world" do
    assert PlugExemple.hello() == :world
  end
end
