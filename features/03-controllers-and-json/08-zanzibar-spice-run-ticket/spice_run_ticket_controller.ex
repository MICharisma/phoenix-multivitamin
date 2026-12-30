# Controllers and JSON · 08 · Zanzibar spice-run ticket
#
# Teaches:
# - The tickets array travels with its station and clerk in one JSON object
# - json/2 can render a collection index
# - The payload is a list of domain maps, not a view template

defmodule PhoenixMultivitaminWeb.ZanzibarSpiceRunTicketController do
  @moduledoc false
  use PhoenixMultivitaminWeb, :controller

  # region: tickets
  # focus: @tickets
  @tickets [
    %{id: "clove-06", clerk: "Asha", craft: "Let L-410", cargo: "clove sacks", kg: 420},
    %{id: "cinnamon-11", clerk: "Asha", craft: "Let L-410", cargo: "cinnamon bales", kg: 310},
    %{id: "nutmeg-02", clerk: "Asha", craft: "Let L-410", cargo: "nutmeg crates", kg: 180}
  ]
  # endregion: tickets

  # region: json-2
  # focus: tickets: @tickets
  def index(conn, _params) do
    json(conn, %{station: "HTZA", clerk: "Asha", tickets: @tickets})
  end

  # endregion: json-2
end
