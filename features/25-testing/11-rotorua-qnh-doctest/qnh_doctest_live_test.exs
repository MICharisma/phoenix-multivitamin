defmodule PhoenixMultivitaminWeb.RotoruaQnhDoctestLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/25-testing/11-rotorua-qnh-doctest"

  test "the catalog form labels a steam-field QNH", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)

    view
    |> form("#qnh-form", qnh: "1013")
    |> render_submit()

    assert has_element?(view, "#qnh-label", "QNH 1013 · steam field")
  end

  # region: render-submit-1
  # focus: render_submit
  test "report the correct side of each pressure limit", %{conn: conn} do
    {:ok, view, _} = live(conn, @path)

    for {reading, reason} <- [
          {"899", "below_floor"},
          {"1081", "above_ceiling"},
          {"1013X", "not_numeric"}
        ] do
      view |> form("#qnh-form", qnh: reading) |> render_submit()
      assert has_element?(view, "#qnh-error", reason)
      refute has_element?(view, "#qnh-label")
    end
  end

  # endregion: render-submit-1
end
