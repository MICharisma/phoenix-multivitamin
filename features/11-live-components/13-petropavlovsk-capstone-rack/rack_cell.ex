# LiveComponents · 13 · Petropavlovsk rack cell
#
# Teaches:
# - update_many/1 plus a parent that coordinates a ping

defmodule PhoenixMultivitaminWeb.PetropavlovskRackCell do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_component

  @sites %{"avacha" => "Avacha", "bezymianny" => "Bezymianny"}

  @impl true
  # region: update-many-1
  # focus: Map.fetch!
  def update_many(assigns_sockets) do
    batch_size = length(assigns_sockets)

    Enum.map(assigns_sockets, fn {%{id: id}, socket} ->
      socket
      |> assign(id: id, site: Map.fetch!(@sites, id), batch_size: batch_size)
    end)
  end

  # endregion: update-many-1

  @impl true
  # region: send-2
  # focus: site: site
  def handle_event("hail_parent", _params, %{assigns: %{site: site}} = socket) do
    send(self(), {:hail, site})
    {:noreply, socket}
  end

  # endregion: send-2

  @impl true
  def render(assigns) do
    ~H"""
    <div id={@id}>
      <p id={"site-" <> @id}>{@site}</p>
      <p id={"batch-" <> @id}>{@batch_size}</p>
      <%!-- region: phx-target --%>
      <%!-- focus: @myself --%>
      <button
        id={"hail-" <> @id}
        type="button"
        phx-click="hail_parent"
        phx-target={@myself}
      >
        Hail {@site}
      </button>
      <%!-- endregion: phx-target --%>
    </div>
    """
  end
end
