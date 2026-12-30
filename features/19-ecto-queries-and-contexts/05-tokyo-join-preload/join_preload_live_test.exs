defmodule PhoenixMultivitaminWeb.TokyoJoinPreloadLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/05-tokyo-join-preload"

  test "join-preload exposes airline name on each crew", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: has-element-3
    # focus: Japan Airlines
    assert has_element?(view, "#crew-count", "2")
    assert has_element?(view, "#tokyo-crews", "Japan Airlines")
    assert has_element?(view, "#tokyo-crews", "All Nippon Airways")
    assert has_element?(view, "#tokyo-crews", "JL")
    # endregion: has-element-3
  end
end
