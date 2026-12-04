defmodule Day2 do
  @waypoints "roygbv"
  @positions @waypoints |> String.graphemes() |> Enum.with_index() |> Map.new()
  @len @waypoints |> String.length()
  defp position(char) do
    Map.fetch!(@positions, char)
  end

  def find_next(prev, curr) do
    curr_pos = position(curr)
    prev_pos = position(prev)

    cond do
      prev_pos < curr_pos -> curr_pos - prev_pos
      prev_pos > curr_pos -> @len - prev_pos + curr_pos
      prev_pos == curr_pos -> @len
    end
  end

  def calc_distances(_prev, []), do: 0

  def calc_distances(prev, next) do
    {char, distance} =
      next
      |> Enum.map(fn e -> {e, find_next(prev, e)} end)
      |> Enum.max_by(fn {_char, distance} -> distance end)

    distance + calc_distances(char, List.delete(next, char))
  end
end

IO.puts("Part1:")

input = File.read!("02.txt") |> String.trim() |> String.graphemes()

input
|> Enum.chunk_every(2, 1, :discard)
|> Enum.map(fn [prev, curr] -> Day2.find_next(prev, curr) end)
|> Enum.sum()
|> IO.puts()

IO.puts("Part2:")
[first | next] = input
IO.puts(Day2.calc_distances(first, next))
