# LiveComponents · 11 · Lae assign split
#
# Teaches:
# - Assigns the parent owns versus assigns the child owns

defmodule PhoenixMultivitaminWeb.LaeAssignSplitLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.LaeSplitCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Lae assign split", "Kila", "Fokker F27")
     |> assign(:pad, "north")}
  end

  @impl true
  # region: handle-event-3
  # focus: :pad
  def handle_event("swing_south", _params, socket) do
    {:noreply, assign(socket, :pad, "south")}
  end

  # endregion: handle-event-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 11 · Lae assign split
      </p>

      <h1>Lae assign split</h1>
      <p class="lede">
        Clerk {@clerk} owns the {@craft} pad. The cell owns its taps. A pad
        swing does not reset the taps.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <button id="swing-south" type="button" phx-click="swing_south">
        Swing south
      </button>

      <.live_component module={LaeSplitCell} id="split-cell" pad={@pad} />
    </Layouts.app>
    """
  end
end
