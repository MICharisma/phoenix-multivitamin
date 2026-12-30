# LiveComponents · 11 · Lae split cell
#
# Teaches:
# - The child owns taps; the parent owns the pad

defmodule PhoenixMultivitaminWeb.LaeSplitCell do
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
  # region: update-2
  # focus: pad: pad
  def update(%{id: id, pad: pad}, socket) do
    {:ok, assign(socket, id: id, pad: pad)}
  end

  # endregion: update-2

  @impl true
  # region: update-3
  # focus: update(
  def handle_event("tap_cell", _params, socket) do
    {:noreply, update(socket, :taps, &(&1 + 1))}
  end

  # endregion: update-3

  @impl true
  def render(assigns) do
    ~H"""
    <div id={@id}>
      <p id="cell-pad">{@pad}</p>
      <p id="cell-taps">{@taps}</p>
      <button id="tap-cell" type="button" phx-click="tap_cell" phx-target={@myself}>
        Tap cell
      </button>
    </div>
    """
  end
end
