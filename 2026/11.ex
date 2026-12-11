defmodule Day11 do
  def do_line([_, _, a, b, c, "if", "acc", ">", second_num], acc) do
    if acc > String.to_integer(second_num),
      do: do_line(["acc", "=", a, b, c], acc),
      else: acc
  end

  def do_line([_, _, a, b, c, "if", "acc", "<", second_num], acc) do
    if acc < String.to_integer(second_num),
      do: do_line(["acc", "=", a, b, c], acc),
      else: acc
  end

  def do_line([_, _, a, b, c, "if", second_num, ">", "acc"], acc) do
    if String.to_integer(second_num) > acc,
      do: do_line(["acc", "=", a, b, c], acc),
      else: acc
  end

  def do_line([_, _, a, b, c, second_num, "<", "acc"], acc) do
    if String.to_integer(second_num) < acc,
      do: do_line(["acc", "=", a, b, c], acc),
      else: acc
  end

  def do_line([_, _, "acc", "+", num], acc) do
    acc + String.to_integer(num)
  end

  def do_line([_, _, num, "+", "acc"], acc) do
    String.to_integer(num) + acc
  end

  def do_line([_, _, num, "-", "acc"], acc) do
    String.to_integer(num) - acc
  end

  def do_line([_, _, "acc", "-", num], acc) do
    acc - String.to_integer(num)
  end
end

# Part 1 is basically Python code so renaming 11.txt to 11.py and fixing the if lines would suffice, but alas
input =
  File.read!("11.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(&String.split(&1, " "))

IO.puts("Part1:")

Enum.reduce(input, 2026, &Day11.do_line(&1, &2))
|> IO.inspect()
