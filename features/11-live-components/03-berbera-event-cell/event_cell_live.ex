# LiveComponents · 03 · Berbera event cell
#
# Teaches:
# - handle_event/3 in the component, not the parent

defmodule PhoenixMultivitaminWeb.BerberaEventCellLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  alias PhoenixMultivitaminWeb.BerberaEventCell

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Berbera event cell", "Hodan", "Shorts 330")
     |> assign(:parent_stand, "quiet")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveComponents · 03 · Berbera event cell
      </p>

      <h1>Berbera event cell</h1>
      <p class="lede">
        Clerk {@clerk} parks the {@craft} inside the cell. The parent never
        hears the click.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="parent-stand">{@parent_stand}</p>

      <.live_component module={BerberaEventCell} id="event-cell" />
    </Layouts.app>
    """
  end
end
