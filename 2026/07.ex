defmodule Day7 do
  defp add_coords({x, y}, {x_other, y_other}) do
    {x + x_other, y + y_other}
  end

  defp parse_coords(coords_string) do
    [_, x, y] =
      Regex.run(~r/([+-]?\d+),([+-]?\d+)/, coords_string)

    {String.to_integer(x), String.to_integer(y)}
  end

  def resolve_line(_input, [_name, "is", "at", coord]) do
    parse_coords(coord)
  end

  def resolve_line(input, [_name, "is", "between", left, "and", right]) do
    left_line = Map.fetch!(input, left)
    {x, y} = resolve_line(input, left_line)
    other_line = Map.fetch!(input, right)
    {x_other, y_other} = resolve_line(input, other_line)
    {(x + x_other) / 2, (y + y_other) / 2}
  end

  def resolve_line(input, [_name, "is", offset, "from", other]) do
    other_line = Map.fetch!(input, other)
    other_coords = resolve_line(input, other_line)
    add_coords(parse_coords(offset), other_coords)
  end
end

input =
  File.read!("07.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(fn line -> String.split(line, " ", trim: true) end)
  |> Map.new(fn [name | _] = line -> {name, line} end)

shovel = Map.fetch!(input, "SHOVEL")
{p1_x, p1_y} = Day7.resolve_line(input, shovel)
IO.puts("Part1:")
IO.puts("#{p1_x},#{p1_y}")
