# LiveView navigation · 02 · Rovaniemi aurora cabin
#
# Teaches:
# - This module is a different LiveView from the desk
# - navigate/2 mounts it fresh

defmodule PhoenixMultivitaminWeb.RovaniemiAuroraCabinLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  # region: mount-3
  # focus: :clicks
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Rovaniemi aurora desk", "Aino", "ATR 72")
     |> assign(:clicks, 0)}
  end

  # endregion: mount-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 02 · Rovaniemi aurora desk
      </p>

      <h1>Rovaniemi aurora desk</h1>
      <p class="lede">
        Clerk {@clerk} is in the {@craft} cabin. This is a new LiveView process.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="cabin-clicks">{@clicks}</p>
      <p id="surface-name">cabin</p>
    </Layouts.app>
    """
  end
end
