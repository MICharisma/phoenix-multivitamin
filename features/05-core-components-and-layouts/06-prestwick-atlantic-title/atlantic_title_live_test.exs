defmodule PhoenixMultivitaminWeb.PrestwickAtlanticTitleLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/05-core-components-and-layouts/06-prestwick-atlantic-title"

  test "the root layout suffix sits on the assigned page_title", %{conn: conn} do
    conn = get(conn, @path)
    html = html_response(conn, 200)
    assert html =~ "Prestwick Atlantic title · Phoenix"
    assert html =~ "Mhairi"
    assert html =~ "Airbus A380"
  end

  # region: page-title-1
  # focus: data-suffix
  test "retitling keeps the layout suffix", %{conn: conn} do
    {:ok, view, html} = live(conn, @path)
    assert page_title(view) == "Prestwick Atlantic title · Phoenix"
    assert html =~ ~s(data-suffix=" · Phoenix")
    # endregion: page-title-1
    # region: page-title-1-4
    # focus: page_title
    render_click(element(view, "#retitle-crossing"))
    assert page_title(view) == "Prestwick A380 crossing"
    # endregion: page-title-1-4
  end
end
