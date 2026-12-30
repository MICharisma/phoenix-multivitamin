# LiveComponents · 12 · Bodø survive cell
#
# Teaches:
# - A component that survives a parent re-render

defmodule PhoenixMultivitaminWeb.BodoSurviveCellLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.BodoSurviveCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Bodø survive cell", "Sigrid", "Lockheed P-3 Orion")
     |> assign(:ticks, 0)}
  end

  @impl true
  # region: update-3
  # focus: :ticks
  def handle_event("tick_parent", _params, socket) do
    {:noreply, update(socket, :ticks, &(&1 + 1))}
  end

  # endregion: update-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 12 · Bodø survive cell
      </p>

      <h1>Bodø survive cell</h1>
      <p class="lede">
        Clerk {@clerk} ticks the {@craft} parent. Watch the tick change inside
        the cell while its mount number stays put.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="parent-ticks">{@ticks}</p>

      <button id="tick-parent" type="button" phx-click="tick_parent">
        Tick parent
      </button>

      <%!-- region: live-component-1 --%>
      <%!-- focus: tick= --%>
      <.live_component module={BodoSurviveCell} id="survive-cell" tick={@ticks} />
      <%!-- endregion: live-component-1 --%>
    </Layouts.app>
    """
  end
end
