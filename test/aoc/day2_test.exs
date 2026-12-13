defmodule AOCTest.Day2 do
  use ExUnit.Case

  test "part 1 golden" do
    results =
      AOC.priv_path("day2/part1_test")
      |> File.stream!()
      |> Enum.map(&String.trim/1)
      |> Enum.map(&String.graphemes/1)
      |> Enum.map(&AOC.Day2.sum/1)

    assert results == [11, 30, 35]
  end

  test "part 2: test rearrange" do
    [a | _] =
      AOC.priv_path("day2/part2_test")
      |> File.stream!()
      |> Enum.map(&String.trim/1)
      |> Enum.map(&String.graphemes/1)
      |> Enum.map(&AOC.Day2.rearrange/1)

    assert a == "rvvvbg"
  end

  test "part 2: golden" do
    results =
      AOC.priv_path("day2/part2_test")
      |> File.stream!()
      |> Enum.map(&String.trim/1)
      |> Enum.map(&String.graphemes/1)
      |> Enum.map(&AOC.Day2.rearrange/1)
      |> Enum.map(&AOC.Day2.sum/1)

    assert results == [33, 55, 103]
  end
end
