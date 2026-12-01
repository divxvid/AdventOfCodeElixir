defmodule Advent.Year2026.Day01Test do
  use ExUnit.Case

  import Elixir.Advent.Year2026.Day01

  @input "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

  @tag :skip
  test "part1" do
    result = part1(@input)

    assert result == 186_276
  end

  @tag :skip
  test "part2" do
    result = part2(@input)

    assert result == 193_050
  end
end
