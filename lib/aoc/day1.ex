defmodule AOC.Day1 do
  def solve_part1(path) do
    top_3(path)
    |> product()
  end

  def solve_part2(path) do
    bottom_3(path)
    |> product()
  end

  def top_3(path) do
    path = AOC.priv_path(path)

    File.stream!(path)
    |> Stream.map(&String.trim/1)
    |> Stream.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_item, count} -> count end, :desc)
    |> Enum.take(3)
  end

  def bottom_3(path) do
    path = AOC.priv_path(path)

    File.stream!(path)
    |> Stream.map(&String.trim/1)
    |> Stream.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_item, count} -> count end, :asc)
    |> Enum.take(3)
  end

  def product(enumerable) do
    enumerable
    |> Enum.reduce(1, fn {item, _count}, acc -> item * acc end)
  end
end
