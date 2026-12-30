defmodule PhoenixMultivitaminWeb.BuenosAiresLedgerStreamLiveTest do
  use PhoenixMultivitaminWeb.ConnCase

  import Phoenix.LiveViewTest

  alias PhoenixMultivitamin.BuenosAiresLedgerDesk

  @path "/features/19-ecto-queries-and-contexts/12-buenos-aires-ledger-stream"

  # region: has-element-3
  # focus: 8200
  test "stream inside a transaction sums ledger litres", %{conn: conn} do
    insert_schedule!(__DIR__)
    {:ok, view, _html} = live(conn, @path)
    assert has_element?(view, "#total-litres", "8200")
  end

  # endregion: has-element-3

  # region: enumerable-impl-for-1
  # focus: Enumerable.impl_for
  test "Repo.stream outside a transaction raises only when reduced", %{conn: _conn} do
    insert_schedule!(__DIR__)
    stream = BuenosAiresLedgerDesk.open_litres_stream()
    assert Enumerable.impl_for(stream)
    # endregion: enumerable-impl-for-1

    # region: assert-raise-3
    # focus: Enum.sum
    assert_raise RuntimeError, ~r/cannot reduce stream outside of transaction/, fn ->
      Enum.sum(stream)
    end

    # endregion: assert-raise-3
  end
end
