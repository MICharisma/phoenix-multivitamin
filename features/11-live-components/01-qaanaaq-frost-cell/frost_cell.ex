# LiveComponents · 01 · Qaanaaq frost cell
#
# Teaches:
# - A stateful component keeps taps under its own id

defmodule PhoenixMultivitaminWeb.QaanaaqFrostCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @impl true
  # region: mount-1
  # focus: :taps
  def mount(socket) do
    {:ok, assign(socket, :taps, 0)}
  end

  # endregion: mount-1

  @impl true
  # region: update-3
  # focus: update(
  def handle_event("tap_frost", _params, socket) do
    {:noreply, update(socket, :taps, &(&1 + 1))}
  end

  # endregion: update-3

  @impl true
  def render(assigns) do
    ~H"""
    <div id={@id}>
      <p id="cell-clerk">{@clerk}</p>
      <p id="cell-craft">{@craft}</p>
      <p id="frost-taps">{@taps}</p>
      <%!-- region: phx-target --%>
      <%!-- focus: @myself --%>
      <button id="tap-frost" type="button" phx-click="tap_frost" phx-target={@myself}>
        Tap frost
      </button>
      <%!-- endregion: phx-target --%>
    </div>
    """
  end
end
