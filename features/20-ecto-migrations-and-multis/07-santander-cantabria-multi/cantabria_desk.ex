# Ecto migrations and multis · 07 · Santander Cantabria multi
#
# Teaches:
# - Ecto.Multi.insert/3 then insert/3 sharing the first result
# - Repo.transact/1 runs the whole multi

defmodule PhoenixMultivitamin.SantanderCantabriaDesk do
  @moduledoc false

  alias Ecto.Multi
  alias PhoenixMultivitamin.Repo
  alias PhoenixMultivitamin.SantanderFuelSlip
  alias PhoenixMultivitamin.SantanderManifest

  # region: multi-insert-3
  # focus: :manifest
  def file_pair(destination, litres) when is_binary(destination) do
    Multi.new()
    |> Multi.insert(
      :manifest,
      SantanderManifest.changeset(%SantanderManifest{}, %{
        clerk: "Itziar",
        craft: "Boeing 737-800",
        destination: destination
      })
    )
    # endregion: multi-insert-3
    # region: multi-insert-3-2
    # focus: manifest.id
    |> Multi.insert(:fuel_slip, fn %{manifest: manifest} ->
      SantanderFuelSlip.changeset(%SantanderFuelSlip{}, %{
        litres: litres,
        santander_manifest_id: manifest.id
      })
    end)
    # endregion: multi-insert-3-2
    # region: repo-transact-1
    # focus: Repo.transact
    |> Repo.transact()
  end

  # endregion: repo-transact-1
end
