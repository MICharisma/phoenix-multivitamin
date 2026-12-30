# LiveComponents · 12 · Bodø survive cell
#
# Teaches:
# - The same id keeps mount from running again

defmodule PhoenixMultivitaminWeb.BodoSurviveCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @impl true
  def mount(socket) do
    {:ok, assign(socket, :mount_id, System.unique_integer([:positive]))}
  end

  @impl true
  def update(assigns, socket) do
    {:ok, assign(socket, assigns)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div id={@id}>
      <p id="cell-mount" data-mount={@mount_id}>Mount {@mount_id}</p>
      <p id="cell-tick">Parent tick {@tick}</p>
    </div>
    """
  end
end
