defmodule Day8 do
  def extend(seed, round, needed_length) do
    if String.length(seed) > needed_length,
      do: seed,
      else:
        extend(
          seed <> String.reverse(String.slice(seed, (round - 1)..(round * 2 - 2))),
          round + 1,
          needed_length
        )
  end
end

[[_, seed], [_, start], [_, length], _] =
  File.read!("08.txt")
  |> String.split("\n")
  |> Enum.map(fn line -> String.split(line, ": ") end)

IO.inspect(start)
IO.inspect(length)
start = String.to_integer(start) + 100_000_000_000_000
length = String.to_integer(length)
IO.inspect(String.slice(Day8.extend(seed, 1, start), (start - 1)..(start + length - 2)))
