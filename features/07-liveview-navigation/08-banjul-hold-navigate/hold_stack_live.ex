# LiveView navigation · 08 · Banjul hold stack
#
# Teaches:
# - push_navigate from the desk mounts this LiveView

defmodule PhoenixMultivitaminWeb.BanjulHoldStackLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  # region: mount-3
  # focus: :ticks
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Banjul hold navigate", "Fatou", "CRJ200")
     |> assign(:ticks, 0)}
  end

  # endregion: mount-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 08 · Banjul hold navigate
      </p>

      <h1>Banjul hold navigate</h1>
      <p class="lede">
        Clerk {@clerk} holds the {@craft} in the Banjul stack. Fresh process.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="stack-ticks">{@ticks}</p>
      <p id="surface-name">stack</p>
    </Layouts.app>
    """
  end
end
