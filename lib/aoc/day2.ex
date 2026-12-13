defmodule AOC.Day2 do
  def solve_part1() do
    [colors] =
      AOC.priv_path("day2/part1")
      |> File.stream!()
      |> Enum.map(&String.trim/1)
      |> Enum.to_list()

    colors
    |> String.graphemes()
    |> sum()
  end

  def solve_part2() do
    [colors] =
      AOC.priv_path("day2/part1")
      |> File.stream!()
      |> Enum.map(&String.trim/1)
      |> Enum.to_list()

    colors
    |> String.graphemes()
    |> rearrange()
    |> sum()
  end

  def cost(color) when is_bitstring(color) do
    case color do
      "r" -> 6
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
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

  def sum(colors) when is_bitstring(colors) do
    colors = String.graphemes(colors)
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

  def rearrange(colors) when is_list(colors) do
    colors
    |> Enum.frequencies()
    |> Enum.map(fn {color, count} -> String.duplicate(color, count) end)
    |> Enum.sort(fn a, b -> cost(String.first(a)) > cost(String.first(b)) end)
    |> Enum.join()
  end
end
