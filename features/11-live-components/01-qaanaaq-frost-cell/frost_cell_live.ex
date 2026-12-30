# LiveComponents · 01 · Qaanaaq frost cell
#
# Teaches:
# - A stateful component with its own id

defmodule PhoenixMultivitaminWeb.QaanaaqFrostCellLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.QaanaaqFrostCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Qaanaaq frost cell", "Niviaq", "DHC-3 Otter")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 01 · Qaanaaq frost cell
      </p>

      <h1>Qaanaaq frost cell</h1>
      <p class="lede">
        Clerk {@clerk} keeps frost taps for the {@craft} in a cell with its own id.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: live-component-1 --%>
      <%!-- focus: id="frost-cell" --%>
      <.live_component module={QaanaaqFrostCell} id="frost-cell" clerk={@clerk} craft={@craft} />
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
