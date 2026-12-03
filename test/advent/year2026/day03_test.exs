defmodule Advent.Year2026.Day03Test do
  use ExUnit.Case

  import Elixir.Advent.Year2026.Day03

  @tag :skip
  test "part1" do
    input1 = "#...#..
.......
..#...#
.......
#...#..
.......
..#...#"

    input2 = "#.#.#
.....
#.#.#
.....
#.#.#"

    input3 = "#####
#####
#####
#####
#####"

    assert part1(input1) == 2
    assert part1(input2) == 5
    assert part1(input3) == 30
  end

  @tag :skip
  test "part2" do
    input1 = ".#...
....#
.....
#....
...#."
    input2 = "..#....
....#..
.#....#
...#...
#....#.
..#....
....#.."
    input3 = "#.###
.##.#
##.##
.#.#.
.##.#"
    input4 = "#######
#######
#######
#######
#######
#######
#######"

    assert part2(input1) == 1
    assert part2(input2) == 6
    assert part2(input3) == 5
    assert part2(input4) == 196
  end
end
