defmodule Advent.Year2026.Day03 do
  alias Advent.Structures.Grid

  def part1(args) do
    grid = %Grid{} = Grid.new(args)
    hashes = Grid.find(grid, ["#"]) |> Map.get("#")
    dim = min(grid.n_rows, grid.n_cols)

    1..dim
    |> Enum.map(fn sz ->
      hashes
      |> Enum.filter(fn {r, c} ->
        [{r + sz, c}, {r, c + sz}, {r + sz, c + sz}]
        |> Enum.map(fn {x, y} ->
          case Grid.get(grid, x, y) do
            {:ok, "#"} -> true
            _ -> false
          end
        end)
        |> Enum.all?()
      end)
      |> Enum.count()
    end)
    |> Enum.sum()
  end

  # it works but is very slow
  def part2(args) do
    grid = %Grid{} = Grid.new(args)
    hashes = Grid.find(grid, ["#"]) |> Map.get("#")
    dim = min(grid.n_rows, grid.n_cols)

    1..floor(dim * 1.414)
    |> Enum.map(fn sz ->
      hashes
      |> Enum.map(fn {r, c} ->
        0..(sz - 1)
        |> Enum.map(fn d1 ->
          d2 = sz - d1

          [{r + d1, c + d2}, {r + d1 + d2, c + d2 - d1}, {r + d2, c - d1}]
          |> Enum.map(fn {x, y} ->
            case Grid.get(grid, x, y) do
              {:ok, "#"} -> true
              _ -> false
            end
          end)
          |> Enum.all?()
        end)
        |> Enum.map(fn x ->
          if x, do: 1, else: 0
        end)
        |> Enum.sum()
      end)
      |> Enum.sum()
    end)
    |> Enum.sum()
  end
end
