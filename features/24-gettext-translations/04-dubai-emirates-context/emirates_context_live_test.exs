defmodule PhoenixMultivitaminWeb.DubaiEmiratesContextLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  alias PhoenixMultivitaminWeb.DubaiGettext

  @path "/features/24-gettext-translations/04-dubai-emirates-context"

  test "pgettext disambiguates open for gate versus stand", %{conn: conn} do
    # region: gettext-pgettext-4
    # focus: Gettext.pgettext
    Gettext.put_locale(DubaiGettext, "ar")

    assert Gettext.pgettext(DubaiGettext, "gate state", "open") == "مفتوحة"
    assert Gettext.pgettext(DubaiGettext, "stand state", "open") == "شاغر"
    # endregion: gettext-pgettext-4

    # region: render-click-1
    # focus: #paint-stand
    {:ok, view, _html} = live(conn, @path)
    assert render_click(element(view, "#paint-gate")) =~ "مفتوحة"
    assert render_click(element(view, "#paint-stand")) =~ "شاغر"
  end

  # endregion: render-click-1
end
