# LiveView navigation · 04 · Iqaluit medevac hold
#
# Teaches:
# - The hold is a second LiveView reached by a navigate link

defmodule PhoenixMultivitaminWeb.IqaluitMedevacHoldLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  # region: mount-3
  # focus: assign_scenario
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Iqaluit medevac navigate", "Aput", "Dash 8-300")}
  end

  # endregion: mount-3

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 04 · Iqaluit medevac navigate
      </p>

      <h1>Iqaluit medevac navigate</h1>
      <p class="lede">
        Clerk {@clerk} holds the {@craft} on the medevac hold board.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="surface-name">hold</p>
    </Layouts.app>
    """
  end
end
