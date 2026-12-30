# LiveComponents · 12 · Bodø survive cell
#
# Teaches:
# - The same id keeps mount from running again

defmodule PhoenixMultivitaminWeb.BodoSurviveCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @impl true
  # region: mount-1
  # focus: System.unique_integer
  def mount(socket) do
    {:ok, assign(socket, :mount_id, System.unique_integer([:positive]))}
  end

  # endregion: mount-1

  @impl true
  def update(assigns, socket) do
    {:ok, assign(socket, assigns)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <%!-- region: render-1 --%>
    <%!-- focus: data-mount --%>
    <div id={@id}>
      <p id="cell-mount" data-mount={@mount_id}>Mount {@mount_id}</p>
      <p id="cell-tick">Parent tick {@tick}</p>
    </div>
    <%!-- endregion: render-1 --%>
    """
  end
end
