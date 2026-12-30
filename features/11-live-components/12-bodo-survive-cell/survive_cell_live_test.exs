defmodule PhoenixMultivitaminWeb.BodoSurviveCellLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/11-live-components/12-bodo-survive-cell"

  test "the cell keeps one mount across parent ticks", %{conn: conn} do
    # region: regex-run-2
    # focus: data-mount
    {:ok, view, _html} = live(conn, @path)
    [_, mount_id] = Regex.run(~r/data-mount="(\d+)"/, render(view))

    for tick <- 1..2 do
      view |> element("#tick-parent") |> render_click()
      assert has_element?(view, "#cell-tick", "Parent tick #{tick}")
      assert has_element?(view, ~s(#cell-mount[data-mount="#{mount_id}"]))
    end

    # endregion: regex-run-2
  end
end
