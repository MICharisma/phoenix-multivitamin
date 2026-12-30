# LiveView navigation · 04 · Iqaluit medevac navigate
#
# Teaches:
# - <.link navigate={~p}> opens a different LiveView
# - The hold board is a different path and a different LiveView

defmodule PhoenixMultivitaminWeb.IqaluitMedevacNavigateLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Iqaluit medevac navigate", "Aput", "Dash 8-300")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · LiveView navigation · 04 · Iqaluit medevac navigate
      </p>

      <h1>Iqaluit medevac navigate</h1>
      <p class="lede">
        Clerk {@clerk} sends the {@craft} to the hold board with a <code>navigate</code> link.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />
      <p id="surface-name">pad</p>

      <%!-- region: link-1 --%>
      <%!-- focus: navigate= --%>
      <.link
        id="open-hold"
        navigate={~p"/features/07-liveview-navigation/04-iqaluit-medevac-navigate/hold"}
      >
        Open hold
      </.link>
      <%!-- endregion: link-1 --%>
    </Layouts.app>
    """
  end
end
