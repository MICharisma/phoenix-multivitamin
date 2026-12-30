# JS commands · 12 · Grytviken exec brief
#
# Teaches:
# - JS.exec/2 runs a command the server rendered into an attribute

defmodule PhoenixMultivitaminWeb.GrytvikenExecBriefLive do
  @moduledoc false
  use PhoenixMultivitaminWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign_scenario("Grytviken exec brief", "Kirsten", "Aerospatiale Alouette III")}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} variant={:catalog}>
      <p class="breadcrumbs">
        <.link navigate={~p"/"}>Catalog</.link> · JS commands · 12 · Grytviken exec brief
      </p>

      <h1>Grytviken exec brief</h1>
      <p class="lede">
        Clerk {@clerk} execs a server-rendered show command on the {@craft} whale-bird brief.
      </p>

      <.scenario_identity clerk={@clerk} craft={@craft} />

      <%!-- region: js-show-1 --%>
      <%!-- focus: data-open-brief --%>
      <div id="brief-card" data-open-brief={JS.show(to: "#whale-brief")}>
        <%!-- endregion: js-show-1 --%>
        <%!-- region: js-exec-2 --%>
        <%!-- focus: JS.exec --%>
        <button
          id="exec-brief"
          type="button"
          phx-click={JS.exec("data-open-brief", to: "#brief-card")}
        >
          Exec brief
        </button>
        <%!-- endregion: js-exec-2 --%>
      </div>

      <%!-- region: class --%>
      <%!-- focus: hidden --%>
      <p id="whale-brief" class="hidden">Whale-bird brief.</p>
      <%!-- endregion: class --%>
    </Layouts.app>
    """
  end
end
