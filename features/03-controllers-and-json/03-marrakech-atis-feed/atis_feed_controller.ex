# Controllers and JSON · 03 · Marrakech ATIS feed
#
# Teaches:
# - action_fallback/1 receives {:error, changeset} from the action
# - apply_action/2 returns the validated fields or a changeset for the fallback

defmodule PhoenixMultivitaminWeb.MarrakechAtisFeedController do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  # region: action-fallback
  # focus: action_fallback
  action_fallback PhoenixMultivitaminWeb.MarrakechAtisFallback
  # endregion: action-fallback

  @current %{
    station: "GMMX",
    clerk: "Youssef",
    info: "BRAVO",
    wind: "24012KT",
    runway: "10"
  }

  def show(conn, _params) do
    conn
    |> assign(:page_title, "Marrakech ATIS feed")
    |> assign(:flash, conn.assigns[:flash] || %{})
    |> assign(:atis, @current)
    |> render(:show)
  end

  # region: with
  # focus: with {:ok
  def create(conn, %{"atis" => params}) when is_map(params) do
    with {:ok, atis} <- post_atis(params) do
      conn
      |> put_status(:created)
      |> json(%{atis: atis})
    end
  end

  # endregion: with

  def create(_conn, _params), do: post_atis(%{})

  # region: ecto-changeset-apply-action
  # focus: Ecto.Changeset.apply_action
  defp post_atis(params) do
    header = Map.take(@current, [:station, :clerk])
    types = %{info: :string, wind: :string}

    {header, types}
    |> Ecto.Changeset.cast(params, [:info, :wind])
    |> Ecto.Changeset.validate_required([:info, :wind])
    |> Ecto.Changeset.validate_length(:info, min: 8)
    |> Ecto.Changeset.apply_action(:insert)
  end

  # endregion: ecto-changeset-apply-action
end
