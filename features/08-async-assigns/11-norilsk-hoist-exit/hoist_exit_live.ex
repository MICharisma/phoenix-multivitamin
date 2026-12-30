# Async assigns · 11 · Norilsk hoist exit
#
# Teaches:
# - Process.exit/2 inside assign_async is linked to the LiveView
# - A button starts the drill so reconnecting does not trigger another failure

defmodule PhoenixMultivitaminWeb.NorilskHoistExitLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  # region: mount-3
  # focus: :hoist
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Norilsk hoist exit", "Gavril", "Mil Mi-26")
     |> assign(:hoist, nil)}
  end

  # endregion: mount-3

  @impl true
  # region: assign-async-3
  # focus: Process.exit
  def handle_event("start_hoist", _params, socket) do
    {:noreply,
     assign_async(socket, :hoist, fn ->
       Process.exit(self(), :hoist_cable_snap)
     end)}
  end

  # endregion: assign-async-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · Async assigns · 11 · Norilsk hoist exit
      </p>

      <h1>Norilsk hoist exit</h1>
      <p class="lede">
        Clerk {@clerk} starts a hoist on the {@craft}. The async process
        exits. Because it is linked, this LiveView exits too.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <%!-- region: phx-click --%>
      <%!-- focus: phx-click --%>
      <.button id="start-hoist" phx-click="start_hoist">Simulate cable failure</.button>
      <p :if={@hoist && @hoist.loading} id="hoist-loading">Hoist still on the cable.</p>
      <%!-- endregion: phx-click --%>
    </Layouts.app>
    """
  end
end
