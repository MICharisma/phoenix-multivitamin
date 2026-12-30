defmodule PhoenixMultivitaminWeb.MoscowSheremetyevoPluralsLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  alias PhoenixMultivitaminWeb.MoscowGettext

  @path "/features/24-gettext-translations/08-moscow-sheremetyevo-plurals"

  test "Russian ngettext covers 1, few, many, and 21", %{conn: conn} do
    Gettext.put_locale(MoscowGettext, "ru")
    msgid = "1 free stand"
    plural = "%{count} free stands"

    # region: gettext-ngettext-4
    # focus: 21)
    assert Gettext.ngettext(MoscowGettext, msgid, plural, 1) == "1 свободное место"
    assert Gettext.ngettext(MoscowGettext, msgid, plural, 2) == "2 свободных места"
    assert Gettext.ngettext(MoscowGettext, msgid, plural, 5) == "5 свободных мест"
    assert Gettext.ngettext(MoscowGettext, msgid, plural, 21) == "21 свободное место"
    assert Gettext.ngettext(MoscowGettext, msgid, plural, 22) == "22 свободных места"
    # endregion: gettext-ngettext-4

    {:ok, view, html} = live(conn, @path)
    assert html =~ "1 свободное место"
    assert html =~ "21 свободное место"
    assert render_click(element(view, "#spotlight-5")) =~ "5 свободных мест"
  end

  # region: render-click-3
  # focus: "41"
  test "eleven uses the many form and a missing row leaves it selected", %{conn: conn} do
    {:ok, view, _} = live(conn, @path)
    render_click(element(view, "#spotlight-11"))
    assert render_click(view, "spotlight", %{"count" => "41"}) =~ "Choose a count"
    assert has_element?(view, "#spotlight-line", "11 свободных мест")
  end

  # endregion: render-click-3
end
