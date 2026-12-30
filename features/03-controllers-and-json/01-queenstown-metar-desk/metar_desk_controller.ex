# Controllers and JSON · 01 · Queenstown METAR desk
#
# Teaches:
# - One controller serves HTML through render/3 and JSON through json/2
# - The JSON action never asks the HTML view for a template

defmodule PhoenixMultivitaminWeb.QueenstownMetarDeskController do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  # region: metar
  # focus: @metar
  @metar %{
    station: "NZQN",
    observer: "Kahu",
    wind: "32015G28KT",
    visibility: "9999",
    weather: "VCSH",
    cloud: "FEW025 SCT040",
    temperature: "12/04",
    qnh: "1008",
    craft: "King Air 200"
  }
  # endregion: metar

  # region: render-2
  # focus: render(:show)
  def show(conn, _params) do
    conn
    |> assign(:page_title, "Queenstown METAR desk")
    |> assign(:flash, conn.assigns[:flash] || %{})
    |> assign(:metar, @metar)
    |> render(:show)
  end

  # endregion: render-2

  # region: json-2
  # focus: json(
  def export(conn, _params) do
    json(conn, %{metar: @metar, format: "json"})
  end

  # endregion: json-2
end
