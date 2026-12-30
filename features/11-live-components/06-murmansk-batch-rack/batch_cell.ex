# LiveComponents · 06 · Murmansk batch cell
#
# Teaches:
# - update_many/1 is the batch callback (preload/1 is gone)

defmodule PhoenixMultivitaminWeb.MurmanskBatchCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @readings %{"kola" => "1018", "teriberka" => "1009", "lovozero" => "1011"}

  @impl true
  # region: update-many-1
  # focus: length(
  def update_many(assigns_sockets) do
    batch_size = length(assigns_sockets)
    # endregion: update-many-1

    # region: enum-map-2
    # focus: Map.fetch!
    Enum.map(assigns_sockets, fn {assigns, socket} ->
      socket
      |> assign(assigns)
      |> assign(:qnh, Map.fetch!(@readings, assigns.id))
      |> assign(:batch_size, batch_size)
    end)
  end

  # endregion: enum-map-2

  @impl true
  def render(assigns) do
    ~H"""
    <%!-- region: render-1 --%>
    <%!-- focus: @batch_size --%>
    <div id={@id}>
      <p id={"qnh-" <> @id}>{@qnh}</p>
      <p id={"batch-" <> @id}>{@batch_size}</p>
    </div>
    <%!-- endregion: render-1 --%>
    """
  end
end
