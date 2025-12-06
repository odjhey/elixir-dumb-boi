defmodule DumbBoi.HelloWorld do
  use Application

  @impl true
  def start(_type, _args) do
    IO.puts("Hell world yohooo")
    :init.stop()
    {:ok, self()}
  end
end
