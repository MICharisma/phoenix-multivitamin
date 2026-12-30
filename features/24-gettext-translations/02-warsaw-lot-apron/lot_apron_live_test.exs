defmodule PhoenixMultivitaminWeb.WarsawLotApronLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  alias PhoenixMultivitaminWeb.WarsawGettext

  @path "/features/24-gettext-translations/02-warsaw-lot-apron"

  test "Polish ngettext uses three plural forms on the Chopin apron", %{conn: conn} do
    Gettext.put_locale(WarsawGettext, "pl")

    # region: gettext-ngettext-4
    # focus: Gettext.ngettext
    assert Gettext.ngettext(
             WarsawGettext,
             "1 aircraft on the apron",
             "%{count} aircraft on the apron",
             1
           ) == "1 samolot na płycie"

    assert Gettext.ngettext(
             WarsawGettext,
             "1 aircraft on the apron",
             "%{count} aircraft on the apron",
             2
           ) == "2 samoloty na płycie"

    assert Gettext.ngettext(
             WarsawGettext,
             "1 aircraft on the apron",
             "%{count} aircraft on the apron",
             5
           ) == "5 samolotów na płycie"

    # endregion: gettext-ngettext-4

    assert Gettext.ngettext(
             WarsawGettext,
             "1 aircraft on the apron",
             "%{count} aircraft on the apron",
             22
           ) == "22 samoloty na płycie"

    {:ok, view, html} = live(conn, @path)
    assert html =~ "1 samolot na płycie"
    assert html =~ "2 samoloty na płycie"
    assert html =~ "5 samolotów na płycie"

    html = render_click(element(view, "#tally-22"))
    assert html =~ "22 samoloty na płycie"
  end

  # region: render-click-3
  # focus: "5x"
  test "a partial tally cannot replace the selected Polish line", %{conn: conn} do
    {:ok, view, _} = live(conn, @path)
    render_click(element(view, "#tally-2"))
    assert render_click(view, "tally", %{"count" => "5x"}) =~ "Choose a tally"
    assert has_element?(view, "#selected-line", "2 samoloty na płycie")
  end

  # endregion: render-click-3
end
