defmodule Day5 do
  def read_token(token, stack) do
    reg = ~r/^\[(?<op1>\d)?(?<instr>\/|\*|oct|bksp|->)?(?<op2>\d)?\]$/
    [[instr | ops] | _] = Regex.scan(reg, token, capture: :all_names)
    act_token(instr, ops |> Enum.filter(fn char -> char != "" end), stack)
  end

  defp act_token("", [num], "0") do
    num
  end

  defp act_token("", [num], stack) do
    stack <> num
  end

  defp act_token("*", [num], stack) do
    Integer.to_string(String.to_integer(stack) * String.to_integer(num))
  end

  defp act_token("/", [num], stack) do
    Integer.to_string(floor(String.to_integer(stack) / String.to_integer(num)))
  end

  defp act_token("->", [original, num], stack) do
    String.replace(stack, original, num)
  end

  defp act_token("bksp", _num, stack) do
    s = String.graphemes(stack)

    if s |> Enum.count() > 1,
      do: Enum.drop(s, -1) |> Enum.join(),
      else: "0"
  end

  defp act_token("oct", _num, stack) do
    Integer.to_string(String.to_integer(stack), 8)
  end

  def permutations_with_repetition(0, _list), do: [[]]
  def permutations_with_repetition(_k, []), do: []

  def permutations_with_repetition(k, list) do
    for head <- list,
        tail <- permutations_with_repetition(k - 1, list) do
      [head | tail]
    end
  end

  def try_buttons(buttons, seen, curr) do
    buttons_to_stack =
      buttons
      |> Enum.map(fn button -> {curr ++ [button], read_token(button, Map.fetch!(seen, curr))} end)

    new_seen =
      buttons_to_stack
      |> Enum.filter(fn {_k, stack} -> String.length(stack) < 5 end)
      |> Enum.into(seen)

    candidates =
      buttons_to_stack
      |> Enum.filter(fn {_k, stack} -> String.length(stack) < 5 end)
      |> Enum.filter(fn {_k, stack} -> Map.fetch!(seen, curr) != stack end)
      |> Enum.filter(fn {_k, stack} -> !Enum.member?(Map.values(seen), stack) end)
      |> Enum.map(fn {k, _} -> k end)

    case candidates do
      [] ->
        new_seen

      candidates ->
        candidates
        |> Enum.reduce(new_seen, fn k, seen_so_far -> try_buttons(buttons, seen_so_far, k) end)
    end
  end
end

_input = "[9] [*9] [/2] [1->9] [oct] [bksp]" |> String.split(" ", trim: true)

input =
  File.read!("05.txt")
  |> String.split(" ", trim: true)
  |> Enum.map(&String.replace(&1, "\n", ""))

IO.puts("Part1:")

1..3
|> Enum.flat_map(fn k ->
  Day5.permutations_with_repetition(k, input)
  |> Enum.map(fn perm -> Enum.reduce(perm, "0", &Day5.read_token/2) end)
end)
|> Enum.map(&String.to_integer/1)
|> Enum.uniq()
|> Enum.sum()
|> IO.inspect()

IO.puts("Part2:")

Day5.try_buttons(input, %{[] => "0"}, [])
|> Map.values()
|> Enum.map(&String.to_integer/1)
|> Enum.uniq()
|> Enum.sum()
|> IO.inspect()
