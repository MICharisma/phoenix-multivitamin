# LiveView navigation · 13 · Rio Grande Fuegian relief
#
# Teaches:
# - The relief board is a different LiveView

defmodule PhoenixMultivitaminWeb.RioGrandeReliefBoardLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  # region: mount-3
  # focus: :clicks
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Rio Grande Fuegian watch", "Belén", "Beech 1900")
     |> assign(:clicks, 0)}
  end

  # endregion: mount-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 13 · Rio Grande Fuegian watch
      </p>

      <h1>Rio Grande Fuegian watch</h1>
      <p class="lede">
        Clerk {@clerk} has the {@craft} on the relief board. Fresh process.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="relief-clicks">{@clicks}</p>
      <p id="surface-name">relief</p>
    </Layouts.app>
    """
  end
end
