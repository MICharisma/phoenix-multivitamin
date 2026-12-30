defmodule PhoenixMultivitaminWeb.BitolaTargetLampLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/12-js-commands/09-bitola-target-lamp"

  test "to: points at a different lamp than the button", %{conn: conn} do
    # region: has-element-2
    # focus: phx-click
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#light-other")
    assert has_element?(view, "#pelister-lamp")
    assert has_element?(view, "#light-other[phx-click*='#pelister-lamp']")
    refute has_element?(view, "#light-other[phx-click*='#light-other']")
    # endregion: has-element-2
  end
end
