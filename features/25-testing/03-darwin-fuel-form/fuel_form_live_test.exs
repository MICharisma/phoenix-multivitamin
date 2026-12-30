defmodule PhoenixMultivitaminWeb.DarwinFuelFormLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/25-testing/03-darwin-fuel-form"

  # region: render-change-1
  # focus: render_change
  test "render_change paints the litres error beside the input", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#clerk-name", "Jedda")

    view
    |> form("#fuel-slip-form", fuel_slip: %{litres: "5000", bay: "north"})
    |> render_change()

    assert has_element?(view, "#fuel-slip-form", "must be less than or equal to 3200")
  end

  # endregion: render-change-1

  # region: render-submit-1
  # focus: render_submit
  test "form/3 plus render_submit posts a valid Top End slip", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)

    view
    |> form("#fuel-slip-form", fuel_slip: %{litres: "1800", bay: "south"})
    |> render_submit()

    assert has_element?(view, "#posted-slip", "1800 L on the south bay")
  end

  # endregion: render-submit-1

  # region: refute
  # focus: refute
  test "an invalid submit leaves the posting area empty", %{conn: conn} do
    {:ok, view, _} = live(conn, @path)
    view |> form("#fuel-slip-form", fuel_slip: %{litres: "0", bay: "south"}) |> render_submit()
    assert has_element?(view, "#fuel-slip-form", "must be greater than 0")
    refute has_element?(view, "#posted-slip")
  end

  # endregion: refute
end
