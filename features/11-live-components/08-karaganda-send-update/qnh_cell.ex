# LiveComponents · 08 · Karaganda QNH cell
#
# Teaches:
# - send_update/3 writes assigns without a parent re-render of the tree

defmodule PhoenixMultivitaminWeb.KaragandaQnhCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @impl true
  # region: update-2-4
  # focus: correction:
  def update(%{correction: qnh}, socket) do
    {:ok, assign(socket, :qnh, qnh)}
  end

  # endregion: update-2-4

  # region: update-2
  # focus: assign(socket
  def update(assigns, socket) do
    {:ok, assign(socket, assigns)}
  end

  # endregion: update-2

  @impl true
  def render(assigns) do
    ~H"""
    <div id={@id}>
      <p id="cell-qnh">{@qnh}</p>
    </div>
    """
  end
end
