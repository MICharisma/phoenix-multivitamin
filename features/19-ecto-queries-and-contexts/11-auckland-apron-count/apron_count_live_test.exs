defmodule PhoenixMultivitaminWeb.AucklandApronCountLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/11-auckland-apron-count"

  test "Repo.aggregate counts occupied and free stands", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: has-element-3
    # focus: occupied-count
    assert has_element?(view, "#occupied-count", "2")
    assert has_element?(view, "#free-count", "3")
    # endregion: has-element-3
  end

  # region: assert
  # focus: free-count
  test "empty apron aggregates to zero, not nil", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)

    assert has_element?(view, "#occupied-count", "0")
    assert has_element?(view, "#free-count", "0")
  end

  # endregion: assert
end
