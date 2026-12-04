defmodule Day4 do
  def num_candidates(line) do
    line
    |> Enum.uniq()
    |> Enum.count(fn char -> char != "?" end)
  end

  defp num_colors_in_step(step, offset, line) do
    line
    |> Enum.drop(offset)
    |> Enum.take_every(step)
    |> Enum.uniq()
    |> Enum.count(fn char -> char != "?" end)
  end

  def check_line(_, 0) do
    1
  end

  def check_line(line, acc) do
    if Enum.all?(0..acc, fn offset -> num_colors_in_step(acc, offset, line) <= 1 end),
      do: acc,
      else: check_line(line, acc + 1)
  end
end

part1 =
  File.read!("04.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(fn line -> String.graphemes(line) end)
  |> Enum.map(fn line -> Day4.check_line(line, Day4.num_candidates(line)) end)
  |> Enum.sum()

IO.puts("Part1:")
IO.puts(part1)

line2 = File.read!("04_2.txt") |> String.trim() |> String.graphemes()
part2 = Day4.check_line(line2, Day4.num_candidates(line2))
IO.puts("Part2:")
IO.puts(part2)
