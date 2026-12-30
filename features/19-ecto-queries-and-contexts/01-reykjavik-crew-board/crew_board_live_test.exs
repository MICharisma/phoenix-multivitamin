defmodule PhoenixMultivitaminWeb.ReykjavikCrewBoardLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/01-reykjavik-crew-board"

  test "keyword context lists only posted assignments ordered by role", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    assert has_element?(view, "#clerk-name", "Sigríður")
    # region: has-element-3
    # focus: li:first-child
    assert has_element?(view, "#posted-count", "2")
    assert has_element?(view, "#posted-assignments li", "captain")
    assert has_element?(view, "#posted-assignments li", "purser")
    refute has_element?(view, "#posted-assignments", "Katrín")
    assert has_element?(view, "#posted-assignments li:first-child .role", "captain")
    assert has_element?(view, "#posted-assignments li:last-child .role", "purser")
    # endregion: has-element-3
  end
end
