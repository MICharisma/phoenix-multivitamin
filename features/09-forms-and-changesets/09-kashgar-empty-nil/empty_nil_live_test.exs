defmodule PhoenixMultivitaminWeb.KashgarEmptyNilLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/09-forms-and-changesets/09-kashgar-empty-nil"

  test "an empty endurance box casts to nil", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#clerk-name", "Dilbar")
    assert has_element?(view, "#filed-endurance", "not filed")

    # region: render-submit-1
    # focus: "nil"
    view
    |> form("#endurance-card-form", endurance_card: %{endurance_min: ""})
    |> render_submit()

    assert has_element?(view, "#filed-endurance", "nil")
    # endregion: render-submit-1
  end

  test "malformed minutes leave the last filing in place", %{conn: conn} do
    # region: render-submit-1-6
    # focus: "nine"
    {:ok, view, _} = live(conn, @path)
    form(view, "#endurance-card-form", endurance_card: %{endurance_min: "90"}) |> render_submit()
    assert has_element?(view, "#filed-endurance", "90")

    form(view, "#endurance-card-form", endurance_card: %{endurance_min: "nine"})
    |> render_submit()

    assert has_element?(view, "#endurance-card-form", "is invalid")
    assert has_element?(view, "#filed-endurance", "90")
    # endregion: render-submit-1-6
  end
end
