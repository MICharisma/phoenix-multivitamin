defmodule PhoenixMultivitaminWeb.NorilskHoistExitLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/08-async-assigns/11-norilsk-hoist-exit"

  test "an exit from the async process takes down the LiveView", %{conn: conn} do
    html = html_response(get(conn, @path), 200)
    assert html =~ "Norilsk hoist exit"
    assert html =~ "Gavril"
    assert html =~ "Mil Mi-26"

    Process.flag(:trap_exit, true)
    {:ok, view, _} = live(conn, @path)
    ref = Process.monitor(view.pid)
    # The linked task can take down the channel before it replies to the click.
    try do
      view |> element("#start-hoist") |> render_click()
    catch
      :exit, {:hoist_cable_snap, _call} -> :ok
    end

    assert_receive {:DOWN, ^ref, :process, _, :hoist_cable_snap}, 1_000

    {:ok, relief, _} = live(conn, @path)
    assert has_element?(relief, "#start-hoist")
    refute has_element?(relief, "#hoist-loading")
  end
end
