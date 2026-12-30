# Ecto migrations and multis · 12 · Vitoria Basque multi
#
# Teaches:
# - Multi lives only inside the context; the LiveView never builds one
# - Context returns an enforced result struct, not raw Multi changes

defmodule PhoenixMultivitamin.VitoriaBasqueDesk do
  @moduledoc false

  alias Ecto.Multi
  alias PhoenixMultivitamin.Repo
  alias PhoenixMultivitamin.VitoriaBasqueHandover
  alias PhoenixMultivitamin.VitoriaBasqueReceipt
  alias PhoenixMultivitamin.VitoriaHandoverResult

  # region: multi-insert-3
  # focus: :handover
  def hand_over(bay, souls) when is_binary(bay) do
    Multi.new()
    |> Multi.insert(
      :handover,
      VitoriaBasqueHandover.changeset(%VitoriaBasqueHandover{}, %{
        clerk: "Amaia",
        craft: "ATR 42-600",
        bay: bay,
        souls: souls
      })
    )
    # endregion: multi-insert-3
    # region: multi-insert-3-2
    # focus: receipt_code
    |> Multi.insert(:receipt, fn %{handover: handover} ->
      prefix = handover.bay |> String.slice(0, 3) |> String.upcase()
      receipt_code = "VIT-#{prefix}-#{handover.souls}"

      VitoriaBasqueReceipt.changeset(%VitoriaBasqueReceipt{}, %{
        receipt_code: receipt_code,
        vitoria_basque_handover_id: handover.id
      })
    end)
    |> Repo.transact()
    # endregion: multi-insert-3-2
    # region: case
    # focus: %VitoriaHandoverResult
    |> case do
      {:ok, %{handover: handover, receipt: receipt}} ->
        {:ok,
         %VitoriaHandoverResult{
           bay: handover.bay,
           receipt_code: receipt.receipt_code,
           souls: handover.souls
         }}

      {:error, step, value, changes} ->
        {:error, step, value, changes}
    end

    # endregion: case
  end
end
