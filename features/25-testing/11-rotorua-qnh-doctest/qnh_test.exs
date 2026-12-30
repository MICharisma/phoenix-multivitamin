defmodule PhoenixMultivitamin.RotoruaQnhTest do
  use ExUnit.Case, async: true

  # region: doctest
  # focus: doctest
  doctest PhoenixMultivitamin.RotoruaQnh
  # endregion: doctest

  alias PhoenixMultivitamin.RotoruaQnh

  # region: assert-raise
  # focus: assert_raise
  test "delta rejects a climb that is not numeric" do
    assert_raise FunctionClauseError, fn ->
      apply(RotoruaQnh, :delta, ["1013", 1005])
    end
  end

  # endregion: assert-raise
end
