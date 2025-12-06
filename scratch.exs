IO.puts("hello world")

defmodule Hello do
  def greet(name) do
    "hello, #{name}"
  end
end

IO.puts(Hello.greet("yo"))
