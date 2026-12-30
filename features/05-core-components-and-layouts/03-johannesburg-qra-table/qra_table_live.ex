# Core components and layouts · 03 · Johannesburg QRA table
#
# Teaches:
# - Core table and button used as-is, with their default classes

defmodule PhoenixMultivitaminWeb.JohannesburgQraTableLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Johannesburg QRA table")
     |> assign(:clerk, "Thandi")
     |> assign(:scrambled, nil)
     # region: assign-3
     # focus: :pairs
     |> assign(:pairs, [
       %{id: "oryx-1", craft: "Atlas Oryx", status: "armed", pad: "north"},
       %{id: "oryx-2", craft: "Atlas Oryx", status: "spare", pad: "south"}
     ])}

    # endregion: assign-3
  end

  @impl true
  # region: for
  # focus: for pair
  def handle_event("scramble_north", _params, socket) do
    pairs =
      for pair <- socket.assigns.pairs do
        if pair.pad == "north", do: %{pair | status: "scrambled"}, else: pair
      end

    {:noreply, assign(socket, pairs: pairs, scrambled: "north")}
  end

  # endregion: for

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link>
        · Core components and layouts · 03 · Johannesburg QRA table
      </p>

      <h1>Johannesburg QRA table</h1>
      <p class="lede">
        Clerk {@clerk} keeps the Atlas Oryx quick-reaction table at AFB Waterkloof.
        The table and scramble button are core components with no extra class.
      </p>

      <%!-- region: table-1 --%>
      <%!-- focus: row_id= --%>
      <.table id="qra-pairs" rows={@pairs} row_id={& &1.id}>
        <:col :let={pair} label="Craft">{pair.craft}</:col>
        <:col :let={pair} label="Status">{pair.status}</:col>
        <:col :let={pair} label="Pad">{pair.pad}</:col>
      </.table>
      <%!-- endregion: table-1 --%>

      <%!-- region: button-1 --%>
      <%!-- focus: phx-click --%>
      <.button id="scramble-north" phx-click="scramble_north">Scramble north</.button>

      <p :if={@scrambled} id="scrambled-pad">{@scrambled}</p>
      <%!-- endregion: button-1 --%>
    </Layouts.app>
    """
  end
end
