# LiveComponents · 03 · Berbera event cell
#
# Teaches:
# - handle_event/3 runs in the component, not the parent

defmodule PhoenixMultivitaminWeb.BerberaEventCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @impl true
  # region: mount-1
  # focus: "none"
  def mount(socket) do
    {:ok, assign(socket, :stand, "none")}
  end

  # endregion: mount-1

  @impl true
  # region: handle-event-3
  # focus: "south"
  def handle_event("park_south", _params, socket) do
    {:noreply, assign(socket, :stand, "south")}
  end

  # endregion: handle-event-3

  @impl true
  def render(assigns) do
    ~H"""
    <div id={@id}>
      <%!-- region: phx-target --%>
      <%!-- focus: @myself --%>
      <p id="cell-stand">{@stand}</p>
      <button id="park-south" type="button" phx-click="park_south" phx-target={@myself}>
        Park south
      </button>
      <%!-- endregion: phx-target --%>
    </div>
    """
  end
end
