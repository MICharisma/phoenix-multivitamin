# Controllers and JSON · 07 · Entebbe cargo manifest
#
# Teaches:
# - The manifest ID must refer to a filed pallet before the browser can follow it
# - create/2 redirects to show after a successful write
# - The create action does not render a created template
# - redirected_to/1 in tests is the verified show path

defmodule PhoenixMultivitaminWeb.EntebbeCargoManifestController do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  @manifests %{
    "brussels-il76" => %{
      id: "brussels-il76",
      clerk: "Kato",
      craft: "Ilyushin Il-76",
      destination: "Brussels",
      cargo: "relief pallets",
      kg: 18_400
    }
  }

  def new(conn, _params) do
    conn
    |> assign(:page_title, "Entebbe cargo manifest")
    |> assign(:flash, conn.assigns[:flash] || %{})
    |> assign(:form, Phoenix.Component.to_form(%{"id" => "brussels-il76"}, as: :manifest))
    |> render(:new)
  end

  def create(conn, %{"manifest" => %{"id" => id}}) when is_map_key(@manifests, id) do
    redirect(conn,
      to: ~p"/features/03-controllers-and-json/07-entebbe-cargo-manifest/manifests/#{id}"
    )
  end

  def create(conn, _params), do: send_resp(conn, :unprocessable_entity, "Unknown manifest")

  def show(conn, %{"id" => id}) when is_map_key(@manifests, id) do
    manifest = Map.fetch!(@manifests, id)

    conn
    |> assign(:page_title, "Entebbe cargo manifest")
    |> assign(:flash, conn.assigns[:flash] || %{})
    |> assign(:manifest, manifest)
    |> render(:show)
  end

  def show(conn, _params), do: send_resp(conn, :not_found, "Manifest not found")
end
