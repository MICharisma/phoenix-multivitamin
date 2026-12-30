# Controllers and JSON · 13 · Punta Arenas austral load
#
# Teaches:
# - One fallback handles {:error, :not_found} and {:error, changeset}

defmodule PhoenixMultivitaminWeb.PuntaArenasLoadFallback do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  # region: action-fallback
  # focus: :not_found
  def call(conn, {:error, :not_found}) do
    conn
    |> put_status(:not_found)
    |> json(%{error: "load_missing", via: "fallback"})
  end

  # endregion: action-fallback

  # region: ecto-changeset-traverse-errors
  # focus: Ecto.Changeset.traverse_errors
  def call(conn, {:error, %Ecto.Changeset{} = changeset}) do
    conn
    |> put_status(:unprocessable_entity)
    |> json(%{
      error: "invalid_load",
      via: "fallback",
      errors:
        Ecto.Changeset.traverse_errors(
          changeset,
          &PhoenixMultivitaminWeb.CoreComponents.translate_error/1
        )
    })
  end

  # endregion: ecto-changeset-traverse-errors
end
