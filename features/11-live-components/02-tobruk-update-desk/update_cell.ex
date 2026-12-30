# LiveComponents · 02 · Tobruk update cell
#
# Teaches:
# - update/2 runs on every parent assign, not only mount

defmodule PhoenixMultivitaminWeb.TobrukUpdateCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @impl true
  # region: mount-1
  # focus: :update_count
  def mount(socket) do
    {:ok, assign(socket, :update_count, 0)}
  end

  # endregion: mount-1

  @impl true
  # region: update-2
  # focus: assign(assigns)
  def update(assigns, socket) do
    {:ok,
     socket
     |> assign(assigns)
     |> update(:update_count, &(&1 + 1))}
  end

  # endregion: update-2

  @impl true
  def render(assigns) do
    ~H"""
    <div id={@id}>
      <p id="cell-stand">{@stand}</p>
      <p id="update-count">{@update_count}</p>
    </div>
    """
  end
end
