defmodule Advent.Year2026.Day05Test do
  use ExUnit.Case

  import Elixir.Advent.Year2026.Day05

  @input "[9] [*9] [/2] [1->9] [oct] [bksp]"

  @tag :skip
  test "part1" do
    result = part1(@input)

    assert result == 4268
  end

  @tag :skip
  test "part2" do
    result = part2(@input)

    assert result == 35_332_647
  end
end
