defmodule PhoenixMultivitaminWeb.JohannesburgBayFiltersLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/04-johannesburg-bay-filters"

  test "dynamic filters narrow bay cards and empty filters show all", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#card-count", "3")

    view
    |> form("#bay-filter-form", %{bay: "Bay 3", status: "open"})
    |> render_change()

    assert has_element?(view, "#card-count", "1")
    assert has_element?(view, "#bay-cards", "Bay 3")
    assert has_element?(view, "#bay-cards", "open")
    refute has_element?(view, "#bay-cards", "Bay 7")

    view
    |> form("#bay-filter-form", %{bay: "", status: ""})
    |> render_change()

    assert has_element?(view, "#card-count", "3")
  end

  # region: render-change-1
  # focus: min_defects
  test "combine a numeric threshold with a status, then clear it", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _} = live(conn, @path)
    view |> form("#bay-filter-form", status: "open", min_defects: "2") |> render_change()
    assert has_element?(view, "#card-count", "1")
    assert has_element?(view, "#bay-cards", "Bay 3")
    view |> form("#bay-filter-form", status: "open", min_defects: "") |> render_change()
    assert has_element?(view, "#card-count", "2")
  end

  # endregion: render-change-1
end
