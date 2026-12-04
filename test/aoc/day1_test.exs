defmodule AOCTest.Day1 do
  use ExUnit.Case
  doctest AOC

  test "parse txt" do
    path = Application.app_dir(:aoc_2026, "priv/day1/part1_test.txt")

    list = AOC.stream_file(path)

    assert List.first(list) == "57"

    assert List.last(list) == "76"
  end

  test "top 3 frequent element" do
    top_3 =
      AOC.Day1.top_3("day1/part1_test.txt")
      |> Enum.map(fn {item, _count} -> item end)

    assert top_3 == [57, 43, 76]
  end

  test "product of top 3 elements" do
    answer = AOC.Day1.solve("day1/example.txt")
    assert answer == 186_276
  end
end
