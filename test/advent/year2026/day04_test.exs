defmodule Advent.Year2026.Day04Test do
  use ExUnit.Case

  import Elixir.Advent.Year2026.Day04

  # @tag :skip
  test "part1" do
    input = "rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???"
    # input = "o??v???y"
    result = part1(input)

    assert result == 16
    # assert result == 5
  end

  @tag :skip
  test "part2" do
    input = nil
    result = part2(input)

    assert result
  end
end
