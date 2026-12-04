defmodule AOC do
  @moduledoc """
  Documentation for `AOC`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> AOC.hello()
      :world

  """
  def hello do
    :world
  end

  def stream_file(path) do
    path
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Stream.reject(&(&1 == ""))
    |> Enum.to_list()
  end

  def stream_file(path, probe) do
    path
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Stream.each(probe)
    |> Stream.reject(&(&1 == ""))
    |> Enum.to_list()
  end

  def priv_path(path) when is_binary(path) do
    Application.app_dir(:aoc_2026, "priv/" <> path)
  end
end
