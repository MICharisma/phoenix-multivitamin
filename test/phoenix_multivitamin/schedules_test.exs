defmodule PhoenixMultivitamin.SchedulesTest do
  use PhoenixMultivitamin.DataCase

  @seeds Path.expand("../../priv/repo/seeds.exs", __DIR__)

  test "every query desk opens with a schedule and a second setup preserves it" do
    {{:ok, loaded}, _} = Code.eval_file(@seeds)
    assert length(loaded) == 13

    schedules = Map.new(loaded, &{&1, Repo.all(&1)})
    assert Enum.all?(schedules, fn {_, rows} -> rows != [] end)

    assert {{:ok, []}, _} = Code.eval_file(@seeds)
    for {schema, rows} <- schedules, do: assert(Repo.all(schema) == rows)
  end
end
