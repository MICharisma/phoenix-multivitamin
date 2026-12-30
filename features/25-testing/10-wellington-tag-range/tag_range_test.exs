defmodule PhoenixMultivitamin.WellingtonTagRangeTest do
  use ExUnit.Case, async: true

  alias PhoenixMultivitamin.WellingtonRangeLog

  # region: moduletag
  # focus: @moduletag
  @moduletag :cook_strait
  # endregion: moduletag

  # region: setup-all
  # focus: setup_all
  setup_all do
    {:ok, station: "Wellington International", craft: "Dash 8-300"}
  end

  # endregion: setup-all

  # region: setup
  # focus: setup %
  setup %{sector: sector} do
    {:ok, log: WellingtonRangeLog.open!(sector)}
  end

  # endregion: setup

  # region: describetag
  # focus: @describetag
  describe "Cook Strait boarding" do
    @describetag sector: :cook
    # endregion: describetag

    # region: assert
    # focus: WellingtonRangeLog.label
    test "boards Moana's Dash with souls from setup_all", %{
      log: log,
      craft: craft,
      station: station
    } do
      boarded = WellingtonRangeLog.board(log, craft, 48)
      assert WellingtonRangeLog.label(boarded) == "Cook Strait · Dash 8-300 · 48 souls"
      assert station == "Wellington International"
    end

    # endregion: assert

    # region: tag
    # focus: @tag
    @tag souls: 12
    test "a tagged souls count overrides the default boarding", %{
      log: log,
      craft: craft,
      souls: souls
    } do
      boarded = WellingtonRangeLog.board(log, craft, souls)
      assert boarded.souls == 12
      assert boarded.sector == :cook
    end

    # endregion: tag
  end

  # region: describetag-7
  # focus: @describetag
  describe "Harbour boarding" do
    @describetag sector: :harbour

    test "opens the harbour sector from the describe tag", %{log: log, craft: craft} do
      boarded = WellingtonRangeLog.board(log, craft, 36)
      assert WellingtonRangeLog.label(boarded) == "Harbour · Dash 8-300 · 36 souls"
    end
  end

  # endregion: describetag-7
end
