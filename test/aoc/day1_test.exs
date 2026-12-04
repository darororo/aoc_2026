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
    answer = AOC.Day1.solve_part1("day1/part1_test.txt")
    assert answer == 186_276
  end

  test "bottom 3 frequent element" do
    bottom_3 =
      AOC.Day1.bottom_3("day1/part1_test.txt")
      |> Enum.map(fn {item, _count} -> item end)

    assert bottom_3 == [55, 45, 78]
  end

  test "product of bottom 3 elements" do
    answer = AOC.Day1.solve_part2("day1/part1_test.txt")
    assert answer == 193_050
  end
end
