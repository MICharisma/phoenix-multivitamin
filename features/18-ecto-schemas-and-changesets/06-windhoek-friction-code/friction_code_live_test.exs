defmodule PhoenixMultivitaminWeb.WindhoekFrictionCodeLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  alias PhoenixMultivitamin.Repo
  alias PhoenixMultivitamin.WindhoekFrictionReading

  @path "/features/18-ecto-schemas-and-changesets/06-windhoek-friction-code"

  test "custom type casts GOOD and rejects ICE", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#clerk-name", "Ndapewa")

    view
    |> form("#friction-form", friction_reading: %{friction: "ICE"})
    |> render_change()

    assert has_element?(view, "#friction-form", "is invalid")

    view
    |> form("#friction-form", friction_reading: %{friction: "medium", runway: "26"})
    |> render_submit()

    assert has_element?(view, "#stored-friction", "MEDIUM")
    assert Repo.get_by!(WindhoekFrictionReading, runway: "26").friction == "MEDIUM"
  end

  # region: load-1
  # focus: CodeType.load
  test "casting tidies user input while dump and load require a known code" do
    alias PhoenixMultivitamin.WindhoekFrictionCode, as: CodeType
    assert CodeType.cast(" good ") == {:ok, "GOOD"}
    assert CodeType.dump("GOOD") == {:ok, "GOOD"}
    assert CodeType.load("GOOD") == {:ok, "GOOD"}
    assert CodeType.dump("ICE") == :error
    assert CodeType.load("ICE") == :error
  end

  # endregion: load-1
end
