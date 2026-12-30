defmodule PhoenixMultivitaminWeb.SingaporeNamedBindingsLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/19-ecto-queries-and-contexts/03-singapore-named-bindings"

  test "named bindings filter flights by airline IATA", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)

    # region: refute
    # focus: MH608
    assert has_element?(view, "#flight-count", "2")
    assert has_element?(view, "#named-flights", "SQ318")
    assert has_element?(view, "#named-flights", "SQ976")
    refute has_element?(view, "#named-flights", "MH608")
    # endregion: refute
  end
end
