defmodule Advent.Year2026.Day04 do
  def part1(args) do
    String.split(args)
    |> Stream.map(&String.trim/1)
    |> Enum.map(&process_one/1)
    |> Enum.sum()
  end

  def part2(args) do
    barcode =
      String.split(args, "\n", trim: true)
      |> Stream.map(&String.trim/1)
      |> Enum.join()

    process_one(barcode)
  end

  defp process_one(barcode) do
    len = String.length(barcode)
    barcode = String.to_charlist(barcode)

    1..len
    |> Enum.reduce_while(nil, fn cycle_len, _ ->
      if try_cycle_length(cycle_len, barcode) do
        {:halt, cycle_len}
      else
        {:cont, nil}
      end
    end)
  end

  defp try_cycle_length(cycle_len, barcode) do
    imprint = List.duplicate(??, cycle_len)

    result =
      Enum.chunk_every(barcode, cycle_len)
      |> Enum.reduce_while(imprint, fn chunk, imprint ->
        new_imprint =
          Stream.zip(chunk, imprint)
          |> Enum.map(fn {c, i} ->
            cond do
              c == ?? -> i
              c == i -> i
              c != i && i == ?? -> c
              true -> ?$
            end
          end)

        are_equal? =
          Stream.zip(new_imprint, chunk)
          |> Stream.map(fn {ni, c} ->
            cond do
              ni == c -> true
              c == ?? -> true
              true -> false
            end
          end)
          |> Enum.all?()

        if are_equal? do
          {:cont, new_imprint}
        else
          {:halt, :bad}
        end
      end)

    if result == :bad, do: false, else: true
  end
end
