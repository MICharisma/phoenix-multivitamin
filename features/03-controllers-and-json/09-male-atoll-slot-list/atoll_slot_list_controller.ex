# Controllers and JSON · 09 · Malé atoll slot list
#
# Teaches:
# - A missing record is put_status(:not_found) then json/2
# - The body is an error map, not ErrorHTML's "Not Found" text page

defmodule PhoenixMultivitaminWeb.MaleAtollSlotListController do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  @slots %{
    # region: map
    # focus: hulhule-14
    "hulhule-14" => %{
      id: "hulhule-14",
      clerk: "Mariyam",
      craft: "Airbus A321",
      stand: "14",
      island: "Hulhulé",
      minutes: 45
    }
    # endregion: map
  }

  # region: map-fetch
  # focus: Map.fetch
  def show(conn, %{"id" => id}) do
    case Map.fetch(@slots, id) do
      {:ok, slot} ->
        json(conn, %{slot: slot})

      # endregion: map-fetch

      # region: put-status-2
      # focus: :not_found
      :error ->
        conn
        |> put_status(:not_found)
        |> json(%{error: "slot_missing", id: id, station: "VRMM"})
    end

    # endregion: put-status-2
  end
end
