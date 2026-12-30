defmodule PhoenixMultivitaminWeb.AktauCancelWatchLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  @path "/features/08-async-assigns/08-aktau-cancel-watch"

  test "patching the watch cancels the evening METAR and fills midwatch", %{conn: conn} do
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#clerk-name", "Aigerim")
    assert has_element?(view, "#watch-name", "evening")
    assert has_element?(view, "#metar-loading")

    # region: process-monitor-1
    # focus: :DOWN
    # The internal channel query is the one used by render_async in LiveView 1.2.
    {:ok, [evening]} = Phoenix.LiveView.Channel.async_pids(view.pid)
    ref = Process.monitor(evening)
    view |> element("#patch-midwatch") |> render_click()
    assert_receive {:DOWN, ^ref, :process, ^evening, {:shutdown, :cancel}}, 1_000
    # endregion: process-monitor-1
    # region: render-async-1
    # focus: render_async
    assert_patch(view, @path <> "?watch=midwatch")
    html = render_async(view)
    assert html =~ "midwatch 25012KT"
    assert has_element?(view, "#metar-value", "midwatch 25012KT")
    refute has_element?(view, "#metar-value", "evening late")
    # endregion: render-async-1
    assert has_element?(view, "#craft-name", "Antonov An-24")
  end
end
