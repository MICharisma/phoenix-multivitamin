defmodule PhoenixMultivitaminWeb.LisbonDelayRanksLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/10-lisbon-delay-ranks"

  test "window ranks delays per airline by minutes descending", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: assert
    # focus: easyJet
    assert has_element?(view, "#delay-count", "4")
    html = render(view)

    assert html =~ "#1 · TAP Air Portugal · 45 min"
    assert html =~ "#2 · TAP Air Portugal · 12 min"
    assert html =~ "#1 · easyJet · 55 min"
    assert html =~ "#2 · easyJet · 30 min"
    # endregion: assert
  end
end
