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
    |> num_candidates()
  end

  def check_line(_, 0) do
    1
  end

  def check_line(line, start) do
    Enum.find(start..length(line), fn period ->
      Enum.all?(0..(period - 1), fn offset -> num_colors_in_step(period, offset, line) <= 1 end)
    end)
  end
end

input =
  File.read!("04.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(&String.graphemes/1)

part1 =
  input
  |> Enum.map(fn line -> Day4.check_line(line, Day4.num_candidates(line)) end)
  |> Enum.sum()

IO.puts("Part1:")
IO.puts(part1)

line2 = Enum.concat(input)
part2 = Day4.check_line(line2, Day4.num_candidates(line2))
IO.puts("Part2:")
IO.puts(part2)
