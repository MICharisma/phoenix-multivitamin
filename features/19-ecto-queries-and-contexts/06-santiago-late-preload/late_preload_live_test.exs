defmodule PhoenixMultivitaminWeb.SantiagoLatePreloadLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/06-santiago-late-preload"

  test "late preload fills airline after the manifest fetch", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: has-element-3
    # focus: LATAM Cargo
    assert has_element?(view, "#manifest-count", "2")
    assert has_element?(view, "#santiago-manifests", "LATAM Cargo")
    assert has_element?(view, "#santiago-manifests", "045-81234567")
    # endregion: has-element-3
  end
end
