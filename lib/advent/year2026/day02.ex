defmodule Advent.Year2026.Day02 do
  @pattern %{
    ?r => 0,
    ?o => 1,
    ?y => 2,
    ?g => 3,
    ?b => 4,
    ?v => 5
  }

  def part1(args) do
    lst =
      args
      |> String.trim()
      |> String.to_charlist()

    lst = [?r | lst]

    lst
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(fn [c, n] -> distance(c, n) end)
    |> Enum.sum()
  end

  def part2(args) do
    lst =
      args
      |> String.trim()
      |> String.to_charlist()

    lst = [?r | lst]

    count =
      Enum.reduce(lst, Map.new(), fn x, acc ->
        Map.update(acc, x, 1, fn old -> old + 1 end)
      end)

    uniq = Map.keys(count)
    uniq = List.delete(uniq, ?r)
    static_count(count) + dynamic_count(uniq)
  end

  defp distance(x, x), do: 6

  defp distance(curr, next) do
    c_pos = @pattern[curr]
    n_pos = @pattern[next]
    rem(n_pos - c_pos + 6, 6)
  end

  defp permute([]), do: [[]]

  defp permute(list) do
    for h <- list, t <- permute(list -- [h]), do: [h | t]
  end

  defp static_count(count) do
    count
    |> Map.to_list()
    |> Enum.map(fn {_, c} -> 6 * (c - 1) end)
    |> Enum.sum()
  end

  defp dynamic_count([]), do: 0

  defp dynamic_count(uniq) do
    permute(uniq)
    |> Enum.reduce(0, fn p, max_val ->
      v1 = distance(?r, hd(p))

      v2 =
        p
        |> Enum.chunk_every(2, 1, :discard)
        |> Enum.map(fn [c, n] -> distance(c, n) end)
        |> Enum.sum()

      total = v1 + v2
      max(max_val, total)
    end)
  end
end
