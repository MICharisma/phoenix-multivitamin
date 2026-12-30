defmodule PhoenixMultivitaminWeb.QuitoAltitudeTagsLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/08-quito-altitude-tags"

  test "SQLite lower fragment matches mixed-case labels and builds display", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: has-element-3
    # focus: OXYGEN
    assert has_element?(view, "#tag-count", "2")
    assert has_element?(view, "#altitude-tags", "Oxygen @ 9200 ft")
    assert has_element?(view, "#altitude-tags", "OXYGEN @ 9200 ft")
    refute has_element?(view, "#altitude-tags", "flowers")
    # endregion: has-element-3
  end
end
