defmodule Day7 do
  def instruction_from_line(line) do
    Enum.at(line, 2)
  end

  defp add_coords({x, y}, {x_other, y_other}) do
    {x + x_other, y + y_other}
  end

  def resolve_line(input, line, "between") do
    left_line = Map.fetch!(input, Enum.at(line, -3))
    {x, y} = resolve_line(input, left_line, instruction_from_line(left_line))
    other_line = Map.fetch!(input, Enum.at(line, -1))
    {x_other, y_other} = resolve_line(input, other_line, instruction_from_line(other_line))
    IO.puts("between")
    {(x + x_other) / 2, (y + y_other) / 2}
  end

  def resolve_line(_input, line, "at") do
    [{x, y} | _] =
      Regex.scan(~r/([-|+]?\d+),([-|+]?\d+)/, Enum.at(line, -1))
      |> Enum.map(fn [_, x, y] -> {String.to_integer(x), String.to_integer(y)} end)

    IO.puts("at")
    IO.inspect({x, y})
    {x, y}
  end

  def resolve_line(input, line, _instr) do
    [offset | _] =
      Regex.scan(~r/([-|+]?\d+),([-|+]?\d+)/, Enum.at(line, 2))
      |> Enum.map(fn [_, x, y] -> {String.to_integer(x), String.to_integer(y)} end)

    other = Map.fetch!(input, Enum.at(line, -1))
    other_coords = resolve_line(input, other, instruction_from_line(other))
    IO.puts("offset")
    add_coords(offset, other_coords)
  end
end

input =
  File.read!("07.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(fn line -> String.split(line, " ", trim: true) end)
  |> Map.new(fn line -> {Enum.at(line, 0), line} end)
  |> IO.inspect()

shovel = Map.fetch!(input, "SHOVEL")
part1 = Day7.resolve_line(input, shovel, Day7.instruction_from_line(shovel))
IO.puts("Part1:")
IO.inspect(part1)
