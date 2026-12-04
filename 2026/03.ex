defmodule Day3 do
  defp calculate_delta({x1, y1}, {x2, y2}) do
    {x2 - x1, y2 - y1}
  end

  defp delta_to_distance({x, y}) do
    abs(x) + abs(y)
  end

  defp rotate_delta({x, y}) do
    {-y, x}
  end

  defp apply_delta({x, y}, {x_other, y_other}) do
    {x + x_other, y + y_other}
  end

  defp candidate?({x, y}, {x_other, y}, :part1) do
    x_other > x
  end

  defp candidate?(_, _, :part1) do
    false
  end

  defp candidate?({x, y}, {x_other, y_other}, :part2) do
    x_other > x && y_other >= y
  end

  def num_squares_for_cord(start, coords, len, part) do
    coords
    # does top right exist?
    |> Enum.filter(fn other -> candidate?(start, other, part) end)
    |> Enum.map(fn curr -> calculate_delta(start, curr) end)
    # distance > len of input can't be square
    |> Enum.filter(fn curr -> delta_to_distance(curr) <= len end)
    |> Enum.count(fn curr ->
      # bottom left &&
      # diagonal
      MapSet.member?(coords, apply_delta(start, rotate_delta(curr))) &&
        MapSet.member?(coords, apply_delta(apply_delta(start, curr), rotate_delta(curr)))
    end)
  end
end

input =
  File.read!("03.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(fn line -> String.graphemes(line) end)

len = length(input)

indexes =
  for {row, y} <- Enum.with_index(input),
      {"#", x} <- Enum.with_index(row),
      into: MapSet.new(),
      do: {x, y}

part1 =
  indexes
  |> Enum.map(fn curr -> Day3.num_squares_for_cord(curr, indexes, len, :part1) end)
  |> Enum.sum()

IO.puts("Part1:")
IO.puts(part1)

part2 =
  indexes
  |> Enum.map(fn curr -> Day3.num_squares_for_cord(curr, indexes, len, :part2) end)
  |> Enum.sum()

IO.puts("Part2:")
IO.puts(part2)
