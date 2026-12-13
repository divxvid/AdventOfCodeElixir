defmodule Advent.Year2026.Day05 do
  def part1(args) do
    instructions =
      args
      |> String.split([" ", "\n"], trim: true)
      |> Enum.map(&parse_command/1)

    set = MapSet.new() |> MapSet.put(0)

    1..3
    |> Enum.reduce(set, fn _, set ->
      new_values =
        set
        |> Enum.flat_map(fn v ->
          instructions
          |> Enum.map(fn instr -> apply_command(instr, v) end)
        end)

      Enum.reduce(new_values, set, fn v, set ->
        MapSet.put(set, v)
      end)
    end)
    |> Enum.sum()
  end

  def part2(args) do
    instructions =
      args
      |> String.split([" ", "\n"], trim: true)
      |> Enum.map(&parse_command/1)

    set = MapSet.new() |> MapSet.put(0)

    1..100
    |> Enum.reduce_while(set, fn _, set ->
      new_values =
        set
        |> Enum.flat_map(fn v ->
          instructions
          |> Enum.map(fn instr -> apply_command(instr, v) end)
          |> Enum.filter(&(&1 < 10000))
        end)

      prev_sz = MapSet.size(set)

      set =
        new_values
        |> Enum.reduce(set, fn v, set ->
          MapSet.put(set, v)
        end)

      new_sz = MapSet.size(set)
      if prev_sz == new_sz, do: {:halt, set}, else: {:cont, set}
    end)
    |> Enum.sum()
  end

  defp apply_command({:append, x}, cv), do: cv * 10 + x
  defp apply_command({:mult, x}, cv), do: cv * x
  defp apply_command({:div, x}, cv), do: div(cv, x)
  defp apply_command({:backspace}, cv), do: div(cv, 10)
  defp apply_command({:octal}, cv), do: Integer.digits(cv, 8) |> Integer.undigits()

  defp apply_command({:replace, x, y}, cv) do
    Integer.digits(cv)
    |> Enum.map(fn a ->
      case a do
        ^x -> y
        _ -> a
      end
    end)
    |> Integer.undigits()
  end

  defp parse_command("[oct]"), do: {:octal}
  defp parse_command("[bksp]"), do: {:backspace}
  defp parse_command(<<"[", digit, "]">>), do: {:append, digit - ?0}
  defp parse_command(<<"[*", digit, "]">>), do: {:mult, digit - ?0}
  defp parse_command(<<"[/", digit, "]">>), do: {:div, digit - ?0}
  defp parse_command(<<"[", a, "->", b, "]">>), do: {:replace, a - ?0, b - ?0}
end
