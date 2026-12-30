defmodule PhoenixMultivitaminWeb.DohaComposedDeskLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/13-doha-composed-desk"

  test "composable filters narrow legs through the context door", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    assert has_element?(view, "#leg-count", "1")
    assert has_element?(view, "#composed-legs", "Singapore")
    refute has_element?(view, "#composed-legs", "Athens")
    refute has_element?(view, "#composed-legs", "Oman Air")

    # region: render-change-1
    # focus: "800"
    view
    |> form("#compose-form", %{airline: "Qatar Airways", status: "", min_cargo_kg: "800"})
    |> render_change()

    assert has_element?(view, "#leg-count", "2")
    assert has_element?(view, "#composed-legs", "Singapore")
    assert has_element?(view, "#composed-legs", "Muscat")
    refute has_element?(view, "#composed-legs", "Athens")
    # endregion: render-change-1
  end

  test "partial numbers cannot truncate a cargo filter", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _} = live(conn, @path)
    render_change(view, "compose_filters", %{"min_cargo_kg" => "800kg"})
    assert has_element?(view, "#leg-count", "4")
  end
end
