defmodule PhoenixMultivitaminWeb.HelsinkiOverdueCardsLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/07-helsinki-overdue-cards"

  test "exists subquery keeps only aircraft with overdue cards", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: refute
    # focus: Radio panel
    assert has_element?(view, "#aircraft-count", "1")
    assert has_element?(view, "#overdue-aircraft", "OH-ATF")
    assert has_element?(view, "#overdue-aircraft", "Prop de-ice boot")
    assert has_element?(view, "#overdue-aircraft", "Cabin light")
    refute has_element?(view, "#overdue-aircraft", "Radio panel")
    refute has_element?(view, "#overdue-aircraft", "OH-ATG")
    # endregion: refute
  end
end
