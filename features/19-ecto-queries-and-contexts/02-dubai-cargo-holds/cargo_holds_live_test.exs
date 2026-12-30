defmodule PhoenixMultivitaminWeb.DubaiCargoHoldsLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/02-dubai-cargo-holds"

  test "pipe syntax lists sealed holds ordered by hold code", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: refute
    # focus: refute
    assert has_element?(view, "#sealed-count", "2")
    assert has_element?(view, "#sealed-holds", "A")
    assert has_element?(view, "#sealed-holds", "C")
    refute has_element?(view, "#sealed-holds", "B")
    assert has_element?(view, "#sealed-holds li:first-child .hold-code", "A")
    assert has_element?(view, "#sealed-holds li:last-child .hold-code", "C")
    # endregion: refute
  end
end
