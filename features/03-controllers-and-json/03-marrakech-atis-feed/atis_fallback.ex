# Controllers and JSON · 03 · Marrakech ATIS feed
#
# Teaches:
# - A fallback controller's call/2 is the error body
# - Changeset errors become a JSON map, not an HTML 500

defmodule PhoenixMultivitaminWeb.MarrakechAtisFallback do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  # region: ecto-changeset-traverse-errors
  # focus: Ecto.Changeset.traverse_errors
  def call(conn, {:error, %Ecto.Changeset{} = changeset}) do
    conn
    |> put_status(:unprocessable_entity)
    |> json(%{
      error: "invalid_atis",
      errors:
        Ecto.Changeset.traverse_errors(
          changeset,
          &PhoenixMultivitaminWeb.CoreComponents.translate_error/1
        )
    })
  end

  # endregion: ecto-changeset-traverse-errors
end
