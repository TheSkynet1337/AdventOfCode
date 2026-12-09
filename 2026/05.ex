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
    stack
    |> String.graphemes()
    |> Enum.map(fn
      char when char == original ->
        num

      char ->
        char
    end)
    |> Enum.join()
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

  def resolve_list([], stack) do
    stack
  end

  def resolve_list([t | ts], stack) do
    resolve_list(ts, read_token(t, stack))
  end
end

_input = "[9] [*9] [/2] [1->9] [oct] [bksp]" |> String.split(" ", trim: true)

input =
  File.read!("05.txt")
  |> String.split(" ", trim: true)
  |> Enum.map(&String.replace(&1, "\n", ""))

1..3
|> Enum.flat_map(fn k ->
  Day5.permutations_with_repetition(k, input)
  |> Enum.map(fn perm -> Day5.resolve_list(perm, "0") end)
end)
|> Enum.map(&String.to_integer/1)
|> Enum.uniq()
|> Enum.sum()
|> IO.inspect()
