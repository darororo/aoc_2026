defmodule AOC.Day2 do
  def solve() do
    [colors] =
      AOC.priv_path("day2/part1")
      |> File.stream!()
      |> Enum.map(&String.trim/1)
      |> Enum.to_list()

    colors
    |> String.graphemes()
    |> sum()
  end

  def cost(color) when is_bitstring(color) do
    case color do
      "r" -> 0
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
      _ -> 0
    end
  end

  @spec distance(bitstring(), bitstring()) :: integer()
  def distance(left, right) do
    cond do
      cost(left) >= cost(right) -> cost(right) - cost(left) + 6
      cost(left) < cost(right) -> cost(right) - cost(left)
    end
  end

  def sum(colors) when is_list(colors) do
    [from, to | tail] = colors

    sum(from, to, tail, distance("r", from))
  end

  defp sum(from, to, [last], total) do
    distance(from, to) + distance(to, last) + total
  end

  defp sum(from, to, colors, total) do
    [next | tail] = colors
    sum(to, next, tail, distance(from, to) + total)
  end
end
