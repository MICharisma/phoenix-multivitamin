defmodule PhoenixMultivitaminWeb.CopenhagenCapstoneDeskLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/05-core-components-and-layouts/13-copenhagen-capstone-desk"

  test "the desk ships catalog layout, core table, and a modal", %{conn: conn} do
    {:ok, view, html} = live(conn, @path)
    assert html =~ "catalog-shell"
    assert html =~ "Freja"
    assert html =~ "Airbus A220-300"
    assert has_element?(view, "#kastrup-stands")
    assert has_element?(view, "#a17")
    assert has_element?(view, "#b09")
    assert has_element?(view, "#hold-modal")
    assert has_element?(view, "#open-hold")
  end

  test "confirming the hold paints a flash through the layout", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)
    # region: has-element-3
    # focus: #b09
    render_click(element(view, "#open-hold"))
    html = render_click(element(view, "#confirm-hold button"))
    assert html =~ "Freja held A17 for the A220-300"
    assert has_element?(view, "#flash-info")
    assert has_element?(view, "#a17", "held")
    assert has_element?(view, "#b09", "empty")
    # endregion: has-element-3
  end

  # region: render-click-2
  # focus: close_hold
  test "releasing the hold before confirmation leaves A17 boarding", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)
    view |> element("#open-hold") |> render_click()
    assert has_element?(view, "#hold-modal[phx-window-keydown]")
    refute has_element?(view, "#hold-modal[data-cancel*=hide]")
    render_click(view, "close_hold")
    assert has_element?(view, "#hold-modal.hidden")
    assert has_element?(view, "#a17", "boarding")
    view |> element("#open-hold") |> render_click()
    refute has_element?(view, "#hold-modal.hidden")
  end

  # endregion: render-click-2
end
