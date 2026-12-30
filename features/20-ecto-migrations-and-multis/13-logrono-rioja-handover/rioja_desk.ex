# Ecto migrations and multis · 13 · Logroño Rioja handover
#
# Teaches:
# - Capstone context Multi: insert, run, update, and a note insert
# - Unique batch_code short-circuits with the failed step named

defmodule PhoenixMultivitamin.LogronoRiojaDesk do
  @moduledoc false

  alias Ecto.Multi
  alias PhoenixMultivitamin.LogronoRiojaBatch
  alias PhoenixMultivitamin.LogronoRiojaNote
  alias PhoenixMultivitamin.Repo

  # region: multi-insert-3
  # focus: "open"
  def seal_batch(batch_code, note_body)
      when is_binary(batch_code) and is_binary(note_body) do
    Multi.new()
    |> Multi.insert(
      :batch,
      LogronoRiojaBatch.changeset(%LogronoRiojaBatch{}, %{
        clerk: "Laia",
        craft: "Bombardier CRJ900",
        batch_code: batch_code,
        status: "open"
      })
    )
    # endregion: multi-insert-3
    # region: multi-run-3
    # focus: :seal_clock
    |> Multi.run(:seal_clock, fn _repo, %{batch: _batch} ->
      {:ok, DateTime.utc_now(:second)}
    end)
    # endregion: multi-run-3
    # region: multi-update-3
    # focus: :sealed_batch
    |> Multi.update(:sealed_batch, fn %{batch: batch, seal_clock: at} ->
      LogronoRiojaBatch.changeset(batch, %{status: "sealed", sealed_at: at})
    end)
    # endregion: multi-update-3
    # region: multi-insert-3-5
    # focus: :note
    |> Multi.insert(:note, fn %{sealed_batch: batch} ->
      LogronoRiojaNote.changeset(%LogronoRiojaNote{}, %{
        body: note_body,
        logrono_rioja_batch_id: batch.id
      })
    end)
    |> Repo.transact()
  end

  # endregion: multi-insert-3-5
end
