defmodule AOCTest.Day2 do
  use ExUnit.Case

  test "golden" do
    results =
      AOC.priv_path("day2/part1_test")
      |> File.stream!()
      |> Enum.map(&String.trim/1)
      |> Enum.map(&String.graphemes/1)
      |> Enum.map(&AOC.Day2.sum/1)

    assert results == [11, 30, 35]
  end
end
