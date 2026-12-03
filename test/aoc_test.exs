defmodule AOCTest do
  use ExUnit.Case
  doctest AOC

  test "greets the world" do
    assert AOC.hello() == :world
  end

  test "parse txt" do
    path = Application.app_dir(:aoc_2026, "priv/day1/example.txt")

    list = AOC.stream_file(path, &IO.inspect(&1))

    assert List.first(list) == "57"

    assert List.last(list) == "76"
  end
end
