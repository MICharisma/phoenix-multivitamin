defmodule PhoenixMultivitaminWeb.NairobiCargoTotalsLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/09-nairobi-cargo-totals"

  test "group_by having keeps airlines at or above 3000 kg", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: has-element-3
    # focus: 3200
    assert has_element?(view, "#airline-count", "1")
    assert has_element?(view, "#cargo-totals", "Kenya Airways Cargo")
    assert has_element?(view, "#cargo-totals", "3200 kg")
    refute has_element?(view, "#cargo-totals", "Ethiopian Cargo")
    refute has_element?(view, "#cargo-totals", "RwandAir Cargo")
    # endregion: has-element-3
  end
end
