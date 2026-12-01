defmodule Advent.Year2026.Day01 do
  def part1(args) do
    process_input(args)
    |> Enum.sort(fn {_, a}, {_, b} -> a >= b end)
    |> Enum.take(3)
    |> Enum.product_by(fn {x, _} -> x end)
  end

  def part2(args) do
    process_input(args)
    |> Enum.sort(fn {_, a}, {_, b} -> a <= b end)
    |> Enum.take(3)
    |> Enum.product_by(fn {x, _} -> x end)
  end

  defp process_input(input) do
    String.split(input)
    |> Enum.map(&String.to_integer/1)
    |> Enum.reduce(Map.new(), fn x, acc ->
      Map.update(acc, x, 1, fn old -> old + 1 end)
    end)
    |> Map.to_list()
  end
end
