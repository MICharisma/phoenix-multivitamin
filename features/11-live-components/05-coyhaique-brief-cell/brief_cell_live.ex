# LiveComponents · 05 · Coyhaique brief cell
#
# Teaches:
# - send(self(), ...) from parent to a component via update

defmodule PhoenixMultivitaminWeb.CoyhaiqueBriefCellLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.CoyhaiqueBriefCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Coyhaique brief cell", "Ximena", "Cessna 337 Skymaster")
     |> assign(:brief, "pending")}
  end

  @impl true
  # region: send-2
  # focus: :andes_brief
  def handle_event("fetch_brief", _params, socket) do
    send(self(), :andes_brief)
    {:noreply, socket}
  end

  # endregion: send-2

  @impl true
  # region: handle-info-2
  # focus: :brief
  def handle_info(:andes_brief, socket) do
    {:noreply, assign(socket, :brief, "wave over the Simpson")}
  end

  # endregion: handle-info-2

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 05 · Coyhaique brief cell
      </p>

      <h1>Coyhaique brief cell</h1>
      <p class="lede">
        Clerk {@clerk} fetches an Andes brief for the {@craft}. The parent
        sends itself a message, then update/2 fills the cell.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <button id="fetch-brief" type="button" phx-click="fetch_brief">
        Fetch brief
      </button>

      <%!-- region: live-component-1 --%>
      <%!-- focus: brief= --%>
      <.live_component module={CoyhaiqueBriefCell} id="brief-cell" brief={@brief} />
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
