defmodule DumbBoiTest do
  use ExUnit.Case
  doctest DumbBoi

  test "greets the world" do
    assert DumbBoi.hello() == :world
  end
end
