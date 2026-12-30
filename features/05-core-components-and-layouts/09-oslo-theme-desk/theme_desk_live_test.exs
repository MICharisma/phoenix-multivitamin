defmodule PhoenixMultivitaminWeb.OsloThemeDeskLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/05-core-components-and-layouts/09-oslo-theme-desk"

  test "the theme toggle lives in the catalog nav, not the desk surface", %{conn: conn} do
    {:ok, view, html} = live(conn, @path)
    assert has_element?(view, "#controller-name", "Ingrid")
    assert has_element?(view, "#desk-surface", "night desk")
    assert html =~ "Boeing 737 MAX 8"
    # region: has-element-2
    # focus: .catalog-nav
    for theme <- ~w(system light dark) do
      assert has_element?(view, ".catalog-nav [data-phx-theme='#{theme}']")
    end

    # endregion: has-element-2

    # region: refute-1
    # focus: #desk-surface
    refute has_element?(view, "#desk-surface[data-phx-theme], #desk-surface [data-phx-theme]")
    # endregion: refute-1
  end
end
