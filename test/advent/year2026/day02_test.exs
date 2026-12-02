defmodule Advent.Year2026.Day02Test do
  use ExUnit.Case

  import Elixir.Advent.Year2026.Day02

  # @tag :skip
  test "part1" do
    assert part1("roygbv") == 11
    assert part1("vbgyor") == 30
    assert part1("vvvvvv") == 35
  end

  # @tag :skip
  test "part2" do
    assert part2("vrvbvg") == 33
    assert part2("groovyyoyo") == 55
    assert part2("roygbvroygbvroygbv") == 103
  end
end
