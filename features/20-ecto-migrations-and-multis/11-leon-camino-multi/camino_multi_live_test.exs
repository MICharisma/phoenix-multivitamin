defmodule PhoenixMultivitaminWeb.LeonCaminoMultiLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  alias PhoenixMultivitamin.LeonCaminoLeg
  alias PhoenixMultivitamin.LeonCaminoStamp
  alias PhoenixMultivitamin.Repo

  @path "/features/20-ecto-migrations-and-multis/11-leon-camino-multi"

  test "merged Multis write the leg and the stamp together", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)

    view
    |> form("#walk-form", walk: %{from_icao: "LELN", to_icao: "LEBB", stamp: "cruz_de_ferro"})
    |> render_submit()

    # region: repo-get-by-2
    # focus: leon_camino_leg_id
    assert has_element?(view, "#walked-from", "LELN")
    assert has_element?(view, "#walked-stamp", "cruz_de_ferro")

    leg = Repo.get_by!(LeonCaminoLeg, from_icao: "LELN", to_icao: "LEBB")
    assert Repo.get_by!(LeonCaminoStamp, leon_camino_leg_id: leg.id).stamp == "cruz_de_ferro"
  end

  # endregion: repo-get-by-2

  test "a three-letter airport code cannot stamp a leg", %{conn: conn} do
    {:ok, view, _} = live(conn, @path)
    view |> form("#walk-form", walk: %{from_icao: "LEN"}) |> render_submit()
    assert has_element?(view, "#walk-form", "use four capital letters for an ICAO code")
    refute Repo.exists?(LeonCaminoLeg)
    refute Repo.exists?(LeonCaminoStamp)
  end
end
