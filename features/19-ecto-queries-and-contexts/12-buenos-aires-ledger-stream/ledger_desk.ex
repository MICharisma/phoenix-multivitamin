# Ecto queries and contexts · 12 · Buenos Aires ledger stream
#
# Teaches:
# - Repo.stream/2 inside Repo.transact/2
# - Stream reduces without loading the whole ledger into a list first

defmodule PhoenixMultivitamin.BuenosAiresLedgerDesk do
  @moduledoc false
  import Ecto.Query

  alias PhoenixMultivitamin.BuenosAiresLedgerLine
  alias PhoenixMultivitamin.Repo

  # region: repo-transact-1
  # focus: Enum.reduce
  def sum_litres_in_transaction do
    {:ok, total} =
      Repo.transact(fn ->
        total = Enum.reduce(open_litres_stream(), 0, fn litres, acc -> acc + litres end)
        {:ok, total}
      end)

    total
  end

  # endregion: repo-transact-1

  # region: repo-stream-2
  # focus: max_rows
  def open_litres_stream do
    BuenosAiresLedgerLine
    |> order_by([line], asc: line.id)
    |> select([line], line.litres)
    |> Repo.stream(max_rows: 2)
  end

  # endregion: repo-stream-2
end
