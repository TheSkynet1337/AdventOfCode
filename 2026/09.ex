defmodule Day9 do
  @symbols ["|", "-", "F", "7", "J", "L"]
  @connects_down ["|", "F", "7", "."]
  @connects_up ["|", "L", "J", "."]
  @connects_left ["-", "J", "7", "."]
  @connects_right ["-", "F", "L", "."]

  def can_dir?(connects, dir, :applicable) do
    case dir do
      :error ->
        true

      {:ok, symbol} ->
        Enum.member?(connects, symbol)
    end
  end

  def can_dir?(connects, dir, :find) do
    case dir do
      :error ->
        false

      {:ok, symbol} ->
        Enum.member?(connects, symbol)
    end
  end

  def find_candidates(input, {{x, y}, curr}) do
    up = Map.fetch(input, {x, y - 1})
    can_up = can_dir?(@connects_down, up, :find)
    left = Map.fetch(input, {x - 1, y})
    can_left = can_dir?(@connects_right, left, :find)
    down = Map.fetch(input, {x, y + 1})
    can_down = can_dir?(@connects_up, down, :find)
    right = Map.fetch(input, {x + 1, y})
    can_right = can_dir?(@connects_left, right, :find)
    candidates = @symbols
    candidates = if !can_up, do: candidates -- @connects_up, else: candidates
    candidates = if !can_left, do: candidates -- @connects_left, else: candidates
    candidates = if !can_down, do: candidates -- @connects_down, else: candidates
    candidates = if !can_right, do: candidates -- @connects_right, else: candidates
    candidates = Enum.filter(candidates, fn c -> applicable?(input, {{x, y}, c}) end)
    candidates = if candidates == [curr], do: [], else: candidates

    if curr == "#",
      do: {{x, y}, []},
      else: {{x, y}, candidates}
  end

  def applicable?(input, {{x, y}, cand}) do
    case cand do
      "7" ->
        can_dir?(
          (@symbols -- @connects_left) ++ ["#", "."],
          Map.fetch(input, {x + 1, y}),
          :applicable
        ) &&
          can_dir?(
            (@symbols -- @connects_down) ++ ["#", "."],
            Map.fetch(input, {x, y - 1}),
            :applicable
          )

      "J" ->
        can_dir?(
          (@symbols -- @connects_left) ++ ["#", "."],
          Map.fetch(input, {x + 1, y}),
          :applicable
        ) &&
          can_dir?(
            (@symbols -- @connects_up) ++ ["#", "."],
            Map.fetch(input, {x, y + 1}),
            :applicable
          )

      "F" ->
        can_dir?(
          (@symbols -- @connects_down) ++ ["#", "."],
          Map.fetch(input, {x, y - 1}),
          :applicable
        ) &&
          can_dir?(
            (@symbols -- @connects_right) ++ ["#", "."],
            Map.fetch(input, {x - 1, y}),
            :applicable
          )

      "L" ->
        can_dir?(
          (@symbols -- @connects_up) ++ ["#", "."],
          Map.fetch(input, {x, y + 1}),
          :applicable
        ) &&
          can_dir?(
            (@symbols -- @connects_right) ++ ["#", "."],
            Map.fetch(input, {x - 1, y}),
            :applicable
          )

      "|" ->
        can_dir?(
          (@symbols -- @connects_left) ++ ["#", "."],
          Map.fetch(input, {x + 1, y}),
          :applicable
        ) &&
          can_dir?(
            (@symbols -- @connects_right) ++ ["#", "."],
            Map.fetch(input, {x - 1, y}),
            :applicable
          )

      "-" ->
        can_dir?(
          (@symbols -- @connects_down) ++ ["#", "."],
          Map.fetch(input, {x, y - 1}),
          :applicable
        ) &&
          can_dir?(
            (@symbols -- @connects_up) ++ ["#", "."],
            Map.fetch(input, {x, y + 1}),
            :applicable
          )

      "." ->
        true
    end
  end

  def apply_improvement(input, []) do
    input
  end

  def apply_improvement(input, [{{x, y}, new_symbol} | rest]) do
    test = Map.put(input, {x, y}, new_symbol)
    apply_improvement(test, rest)
  end

  def improve_board(input) do
    candidates =
      Enum.map(input, fn coord -> find_candidates(input, coord) end)

    improvements =
      candidates
      |> Enum.filter(fn {_, candidates} -> length(candidates) == 1 end)
      |> Enum.map(fn {{x, y}, [candidate | _]} -> {{x, y}, candidate} end)

    if improvements == [],
      do: input,
      else: improve_board(apply_improvement(input, improvements))
  end

  def cell_cost({{x, y}, char}) do
    (1 + y + x * 1000) *
      case char do
        "|" -> 2
        "-" -> 3
        "F" -> 5
        "7" -> 7
        "L" -> 11
        "J" -> 13
        "#" -> 0
        "." -> 0
      end
  end

  def vis_board_cost(board) do
    Enum.map(board, fn {{x, y}, char} -> {{x, y}, cell_cost({{x, y}, char})} end)
    |> Map.new()
  end

  def board_cost(board) do
    Enum.map(board, fn {{x, y}, char} -> cell_cost({{x, y}, char}) end)
    |> Enum.sum()
  end

  def draw_board(board) do
    board
    |> Map.to_list()
    |> Enum.sort_by(fn {{x, _y}, _symbol} -> x end)
    |> Enum.group_by(fn {{_x, y}, _symbol} -> y end, fn {{_x, _y}, symbol} -> symbol end)
    |> IO.inspect()
  end
end

input =
  File.read!("09.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(&String.graphemes/1)

coords =
  for {row, y} <- Enum.with_index(input),
      {c, x} <- Enum.with_index(row),
      into: %{},
      do: {{x, y}, c}

part1 = Day9.improve_board(coords)

IO.puts("Part1:")
IO.inspect(Day9.board_cost(part1))
